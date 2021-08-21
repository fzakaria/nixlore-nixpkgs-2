From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: 0.27.0 -> 0.27.1
Date: Sat, 21 Aug 2021 18:25:45 +0000
Message-ID: <135077.c903156926@nixpkgs.nixlore.dev>
In-Reply-To: <135077@nixpkgs.nixlore.dev>
References: <135077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135077#issuecomment-903156926
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135077` at 2caeaca5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
11 |   version = "0.27.1";
   |   ^
```
--------

Result of `nixpkgs-review pr 135077` at 2caeaca5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- crawl
- crawlTiles
