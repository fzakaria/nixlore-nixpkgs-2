From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {partition-manager,libsForQt5.kpmcore}: 3.3.1 -> 4.2.0 and fix build
Date: Mon, 22 Feb 2021 18:08:28 +0000
Message-ID: <114016.c783564821@nixpkgs.nixlore.dev>
In-Reply-To: <114016@nixpkgs.nixlore.dev>
References: <114016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114016#issuecomment-783564821
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114016` at 24ea8cfe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calamares <https://gist.github.com/edd33c586636bb811733a30fd405bce2>

--------

Result of `nixpkgs-review pr 114016` at 24ea8cfe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.kpmcore

  4 packages built:

- calamares <https://gist.github.com/19ef7653281a4768a6796c38e2f588b8>
- libsForQt5.kpmcore <https://gist.github.com/5defcfea6cf20139c76c1577dcb7f568> (libsForQt515.kpmcore ,plasma5Packages.kpmcore)
- libsForQt514.kpmcore <https://gist.github.com/05a0eea368762071166fcf2a8c562c9b>
- partition-manager <https://gist.github.com/e3eeb8441689304be2d05bbba134bbb3>

  3 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/libraries/kpmcore/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/partition-manager/default.nix:62:5:
```
   |
62 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/libraries/kpmcore/default.nix:1:16:
```
  |
1 | { stdenv, lib, pkgs, fetchurl, fetchpatch, extra-cmake-modules
  |                ^
```
