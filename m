From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv-quality-menu
Date: Sun, 01 Jan 2023 19:11:50 +0000
Message-ID: <208659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208659
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The mpv quality menu is an userscript for MPV that allows the user to change the streamed video and audio quality (ytdl-format) on the fly.

The mpv quality menu is the successor to the package [youtube-quality](https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/applications/video/mpv/scripts/youtube-quality.nix) that is currently broken when used with the last mpv versions.

You can see the error below (i don't know enough lua to understand the problem myself):
```
[youtube_quality]
[youtube_quality] stack traceback:
[youtube_quality] 	...nstable-2020-02-11/share/mpv/scripts/youtube-quality.lua:210: in function 'download_formats'
[youtube_quality] 	...nstable-2020-02-11/share/mpv/scripts/youtube-quality.lua:81: in function 'fn'
[youtube_quality] 	mp.defaults:230: in function 'fn'
[youtube_quality] 	mp.defaults:65: in function 'handler'
[youtube_quality] 	mp.defaults:380: in function 'handler'
[youtube_quality] 	mp.defaults:510: in function 'call_event_handlers'
[youtube_quality] 	mp.defaults:552: in function 'dispatch_events'
[youtube_quality] 	mp.defaults:503: in function <mp.defaults:502>
[youtube_quality] 	[C]: in ?
[youtube_quality] 	[C]: in ?
[youtube_quality] Lua error: ...nstable-2020-02-11/share/mpv/scripts/youtube-quality.lua:210: attempt to concatenate global 'err' (a nil value)
```
I propose to introduce https://github.com/christoph-heinrich/mpv-quality-menu to nix to provide a working alternative.

**Metadata**

* homepage URL: https://github.com/christoph-heinrich/mpv-quality-menu
* source URL: https://github.com/christoph-heinrich/mpv-quality-menu/releases/tag/v3.0.1
* license: gpl2+
* platforms: unix, linux, darwin
(it should work everywhere mpv can )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208659
