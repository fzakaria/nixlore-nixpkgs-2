From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.26.1 -> 0.27.0
Date: Sat, 31 Jul 2021 11:50:08 +0000
Message-ID: <132205.c890336704@nixpkgs.nixlore.dev>
In-Reply-To: <132205@nixpkgs.nixlore.dev>
References: <132205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132205#issuecomment-890336704
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132205` at 7d0285d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- crawl
- crawlTiles

--------

Result of `nixpkgs-review pr 132205` at 7d0285d1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- crawl
- crawlTiles

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/crawl/default.nix:1:33:
```
  |
1 | { stdenv, lib, fetchFromGitHub, fetchpatch, which, sqlite, lua5_1, perl, python3, zlib, pkg-config, ncurses
  |                                 ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/games/crawl/default.nix:10:3:
```
   |
10 |   name = "crawl-${version}${lib.optionalString tileMode "-tiles"}";
   |   ^
```
Near pkgs/games/crawl/default.nix:11:3:
```
   |
11 |   version = "0.27.0";
   |   ^
```
