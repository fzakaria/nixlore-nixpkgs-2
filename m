From: "samsky72" <samsky72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: retroarchFull - build failure of libretro-picodrive-unstable-2022-12-20
Date: Tue, 31 Jan 2023 14:57:33 +0000
Message-ID: <213793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213793
X-GitHub-Login: samsky72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *retroarchFull*

### Build log
```
building the system configuration...
note: keeping build directory '/tmp/nix-build-libretro-picodrive-unstable-2022-12-20.drv-0'
error: builder for '/nix/store/pcbg2rmm4aym7j39mvfz42j8j4kf5cy4-libretro-picodrive-unstable-2022-12-20.drv' failed with exit code 2;
       last 10 log lines:
       > In file included from pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:13:
       > pico/cd/libchdr/deps/lzma-22.01/include/Alloc.h:39:20: note: previous definition of 'g_AlignedAlloc' with type 'ISzAlloc'
       >    39 | #define g_MidAlloc g_AlignedAlloc
       >       |                    ^~~~~~~~~~~~~~
       > pico/cd/libchdr/deps/lzma-19.00/src/Alloc.c:246:16: note: in expansion of macro 'g_MidAlloc'
       >   246 | const ISzAlloc g_MidAlloc = { SzMidAlloc, SzMidFree };
       >       |                ^~~~~~~~~~
       > make: *** [Makefile:385: pico/cd/libchdr/deps/lzma-19.00/src/Alloc.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > make: *** [Makefile:385: pico/cd/libchdr/deps/lzma-19.00/src/LzmaEnc.o] Error 1
       For full logs, run 'nix log /nix/store/pcbg2rmm4aym7j39mvfz42j8j4kf5cy4-libretro-picodrive-unstable-2022-12-20.drv

```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 samsky@legion  ~/NixOS  nix-shell -p nix-info --run "nix-info -m"                                ✔  909  19:54:21 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8-zen1, NixOS, 23.05 (Stoat), 23.05.20230130.2caf4ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213793
