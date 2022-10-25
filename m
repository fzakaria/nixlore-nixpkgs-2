From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 20210910 -> 20221026
Date: Tue, 25 Oct 2022 22:10:15 +0000
Message-ID: <197798.c1291196023@nixpkgs.nixlore.dev>
In-Reply-To: <197798@nixpkgs.nixlore.dev>
References: <197798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197798#issuecomment-1291196023
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it build for you? Fails here as:
```
build flags: -j16 SHELL=/nix/store/dd3713mm8wql4r2d5jxx0f58g16nfm4h-bash-5.1-p16/bin/bash SDLCONFIG=/nix/store/7j59kg0bsr5
9k7bqp0s4h5gybbqd160z-SDL2-2.24.0/bin/sdl2-config
Building object obj/duke3d/astub.o...^MBuilding object obj/duke3d/sounds_mapster32.o...^MBuilding object obj/duke3d/build_
icon.o...^MBuilding object obj/duke3d/m32common.o...^MBuilding object obj/duke3d/m32def.o...^MBuilding object obj/duke3d/m
32exec.o...^MBuilding object obj/duke3d/m32vars.o...^MBuilding object obj/build/build.o...^MBuilding object obj/build/conf
ig.o...^MBuilding object obj/build/startgtk.editor.o...^MBuilding: make  - -j16 --jobserver-auth=4,5 -- SDLCONFIG=/nix/sto
re/7j59kg0bsr59k7bqp0s4h5gybbqd160z-SDL2-2.24.0/bin/sdl2-config SHELL=/nix/store/dd3713mm8wql4r2d5jxx0f58g16nfm4h-bash-5.1
-p16/bin/bash
Building object obj/duke3d/actors.o...^MBuilding object obj/duke3d/anim.o...^MBuilding object obj/duke3d/cheats.o...^MBuil
ding object obj/duke3d/cmdline.o...^MBuilding object obj/duke3d/config.o...^MIn file included from source/duke3d/rsrc/eduk
e32_icon.c:2,
                 from source/duke3d/rsrc/build_icon.c:1:
source/build/include/sdl_inc.h:17:12: fatal error: SDL2/SDL.h: No such file or directory
   17 | #  include <SDL2/SDL.h>
      |            ^~~~~~~~~~~~
compilation terminated.
Failed building obj/duke3d/build_icon.o from source/duke3d/rsrc/build_icon.c!
```
