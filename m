From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduke32: 20210910 -> 20221026
Date: Thu, 27 Oct 2022 12:10:12 +0000
Message-ID: <197798.c1293432552@nixpkgs.nixlore.dev>
In-Reply-To: <197798@nixpkgs.nixlore.dev>
References: <197798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197798#issuecomment-1293432552
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 197798` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- eduke32
```
error: builder for '/nix/store/7gzpraf0kkv1959h6dkhfn4w34yajsps-eduke32-20221018.drv' failed with exit code 2;
       last 10 log lines:
       > source/imgui/src/imgui_impl_sdl.cpp:71:10: fatal error: SDL.h: No such file or directory
       >    71 | #include <SDL.h>
       >       |          ^~~~~~~
       > compilation terminated.
       > Failed building obj/imgui/imgui_impl_sdl.o from source/imgui/src/imgui_impl_sdl.cpp!
       > make: *** [GNUmakefile:864: obj/imgui/imgui_impl_sdl.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > Built object obj/imgui/imgui_demo.o 
       > Built object obj/imgui/imgui_draw.o 
       > Built object obj/imgui/imgui.o 
       For full logs, run 'nix log /nix/store/7gzpraf0kkv1959h6dkhfn4w34yajsps-eduke32-20221018.drv'.
```
