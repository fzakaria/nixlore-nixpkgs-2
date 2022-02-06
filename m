From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FFmpeg 5.0 build fixes
Date: Sun, 06 Feb 2022 23:48:01 +0000
Message-ID: <158226.c1030943086@nixpkgs.nixlore.dev>
In-Reply-To: <158226@nixpkgs.nixlore.dev>
References: <158226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158226#issuecomment-1030943086
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 158226` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build:
> 
>     * gopro
> 
>     * mplayer

An error of x265:
```
[100%] Linking CXX executable x265
[100%] Built target cli
running tests
/nix/store/0qlq4s175mzlx9g0aqcdk95j92g1z7mf-stdenv-darwin/setup: line 1363: ./test/TestBench: No such file or directory
builder for '/nix/store/sgf9mmgk6c8b063182b6833k6g30is7x-x265-3.5.drv' failed with exit code 127
copying path '/nix/store/87xybaaksc3x34s0jy63qqlj8pa3lyb0-libpng-apng-1.6.37-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/d6iwl2b54l4agfggkvmad59jw1r8wrgh-ffmpeg-5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b8s0lzds41629xdqxg7z42zj5585a4fk-mplayer-unstable-2022-02-03.drv': 1 dependencies couldn't be built
error: build of '/nix/store/b8s0lzds41629xdqxg7z42zj5585a4fk-mplayer-unstable-2022-02-03.drv' failed
```
