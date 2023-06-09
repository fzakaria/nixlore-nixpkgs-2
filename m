From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: init at unstable-2023-06-07
Date: Fri, 09 Jun 2023 13:53:25 +0000
Message-ID: <236629.c1584614389@nixpkgs.nixlore.dev>
In-Reply-To: <236629@nixpkgs.nixlore.dev>
References: <236629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236629#issuecomment-1584614389
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just build this locally and music playback is not working. Clicking on any song on the startpage produces
```
Gjs-Console-Message: 15:49:40.576: Error:  {} ../gst/playback/gsturidecodebin.c(1487): gen_source_element (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin1
Gjs-Console-Message: 15:49:40.596: Error:  {} ../gst/playback/gsturidecodebin.c(1487): gen_source_element (): /GstPlayBin:player/GstURIDecodeBin:uridecodebin2
```
and then clicking the play button again results in 
```
(com.vixalien.muzika:466746): Gjs-CRITICAL **: 15:49:48.575: JS ERROR: Error: Failed to play
play@resource:///com/vixalien/muzika/js/main.js:18828:13
play_pause@resource:///com/vixalien/muzika/js/main.js:18853:12
activate@resource:///com/vixalien/muzika/js/main.js:18775:16
main@resource:///com/vixalien/muzika/js/main.js:19264:14
run@resource:///org/gnome/gjs/modules/script/package.js:206:19
@file:///nix/store/qrmvzpaklrnilnx1x6mc4cjyy6h6mc3j-muzika-unstable-2023-06-07/bin/.com.vixalien.muzika-wrapped:23:40
@file:///nix/store/qrmvzpaklrnilnx1x6mc4cjyy6h6mc3j-muzika-unstable-2023-06-07/bin/.com.vixalien.muzika-wrapped:29:6
```

Also `Preferences` in the burger menu is grayed out for me.
