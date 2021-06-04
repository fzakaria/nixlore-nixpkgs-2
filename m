From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaderc: 2020.2 -> 2021.0
Date: Fri, 04 Jun 2021 14:48:49 +0000
Message-ID: <125681.c854785999@nixpkgs.nixlore.dev>
In-Reply-To: <125681@nixpkgs.nixlore.dev>
References: <125681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125681#issuecomment-854785999
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125681` at 4769ec74 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- plex-mpv-shim

  19 packages built successfully:

- anki
- ankisyncd
- celluloid
- curseradio
- hydrus
- jellyfin-mpv-shim
- jftui
- libplacebo
- minitube
- mnemosyne
- mpc-qt
- mpv-unwrapped
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- somafm-cli
- sublime-music
- warzone2100

--------

Result of `nixpkgs-review pr 125681` at 4769ec74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- plex-media-player
- plex-mpv-shim

  24 packages built successfully:

- anki
- ankisyncd
- celluloid
- curseradio
- haruna
- hydrus
- jellyfin-media-player
- jellyfin-mpv-shim
- jftui
- libplacebo
- minitube
- mnemosyne
- mpc-qt
- mpv
- mpv-unwrapped
- mpvScripts.mpris
- python38Packages.mpv
- python39Packages.mpv
- qimgv
- shaderc
- somafm-cli
- sublime-music
- warzone2100
- ytfzf

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/shaderc/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/compilers/shaderc/default.nix:39:3:
```
   |
39 |   patchPhase = ''
   |   ^
```
