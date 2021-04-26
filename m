From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mldonkey: 3.1.6 -> 3.1.7-2
Date: Mon, 26 Apr 2021 19:24:49 +0000
Message-ID: <120776.c827086317@nixpkgs.nixlore.dev>
In-Reply-To: <120776@nixpkgs.nixlore.dev>
References: <120776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120776#issuecomment-827086317
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120776` at c5305c47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mldonkey

  7 suggestions:

- warning: unused-argument

Unused argument: `bzip2`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:47:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/p2p/mldonkey/default.nix:25:3:
```
   |
25 |   meta = {
   |   ^
```
- warning: unused-argument

Unused argument: `libjpeg`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:81:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                                                                 ^
```
- warning: unused-argument

Unused argument: `ncurses`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:54:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                                      ^
```
- warning: unused-argument

Unused argument: `gd`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:69:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                                                     ^
```
- warning: unused-argument

Unused argument: `libpng`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:73:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                                                         ^
```
- warning: unused-argument

Unused argument: `file`.
Near pkgs/applications/networking/p2p/mldonkey/default.nix:1:63:
```
  |
1 | { lib, stdenv, fetchurl, ocamlPackages, zlib, bzip2, ncurses, file, gd, libpng, libjpeg }:
  |                                                               ^
```
--------

Result of `nixpkgs-review pr 120776` at c5305c47 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mldonkey
