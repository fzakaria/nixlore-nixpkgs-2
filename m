From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: mark audio backend libs as optional, add missing plugin libs
Date: Sat, 23 Jan 2021 12:06:42 +0000
Message-ID: <110582.rc563144889@nixpkgs.nixlore.dev>
In-Reply-To: <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
References: <110582@nixpkgs.nixlore.dev> <110582.patch.32f19166bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110582#discussion_r563144889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
> @@ -1,10 +1,43 @@
> [...]
> +, alsaLib
> +, gtk3
> +
> +, jackSupport ? true, libjack2 ? null
> +, pulseaudioSupport ? true, libpulseaudio ? null
> +, mp3Support ? true, lame ? null
> +, ffmpegSupport ? true, ffmpeg ? null
> +, vlcSupport ? true, vlc ? null

```suggestion
, jackSupport ? true, libjack2
, pulseaudioSupport ? true, libpulseaudio
, mp3Support ? true, lame
, ffmpegSupport ? true, ffmpeg
, vlcSupport ? true, vlc
```
