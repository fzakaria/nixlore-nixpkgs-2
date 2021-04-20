From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: add thepowdertoy core
Date: Tue, 20 Apr 2021 01:56:39 +0000
Message-ID: <119919.c822912815@nixpkgs.nixlore.dev>
In-Reply-To: <119919@nixpkgs.nixlore.dev>
References: <119919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119919#issuecomment-822912815
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119919` at 74ef30b3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libretro.thepowdertoy

  10 suggestions:

- warning: unused-argument

Unused argument: `SDL2_image`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:98:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                                  ^
```
- warning: unused-argument

Unused argument: `fetchFromGitLab`.
Near pkgs/misc/emulators/retroarch/cores.nix:1:43:
```
  |
1 | { lib, stdenv, fetchgit, fetchFromGitHub, fetchFromGitLab, fetchpatch, cmake, pkg-config, makeWrapper, python27, python37, retroarch
  |                                           ^
```
- warning: unused-argument

Unused argument: `SDL_net`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:83:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                   ^
```
- warning: unused-argument

Unused argument: `SDL2`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:92:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                                                            ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/emulators/retroarch/cores.nix:35:5:
```
   |
35 |     installPhase = ''
   |     ^
```
- warning: unused-argument

Unused argument: `gtk2`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:61:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                             ^
```
- warning: unused-argument

Unused argument: `miniupnpc`.
Near pkgs/misc/emulators/retroarch/cores.nix:4:3:
```
  |
4 | , miniupnpc, sfml, xorg, zlib, nasm, libpcap, boost, icu, openssl
  |   ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/misc/emulators/retroarch/cores.nix:2:55:
```
  |
2 | , alsaLib, fluidsynth, curl, hidapi, libGLU, gettext, glib, gtk2, portaudio, SDL, SDL_net, SDL2, SDL2_image, libGL
  |                                                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/misc/emulators/retroarch/cores.nix:632:7:
```
    |
632 |       (fetchpatch {
    |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/retroarch/cores.nix:50:18:
```
   |
50 |       inherit (a) description license;
   |                  ^
```
--------

Result of `nixpkgs-review pr 119919` at 74ef30b3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libretro.thepowdertoy
