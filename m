From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 1.2.0 -> 1.3.0
Date: Wed, 12 May 2021 20:35:10 +0000
Message-ID: <122749.c840079293@nixpkgs.nixlore.dev>
In-Reply-To: <122749@nixpkgs.nixlore.dev>
References: <122749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122749#issuecomment-840079293
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122749` at ac6649b0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gparted

  2 suggestions:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/tools/misc/gparted/default.nix:1:45:
```
  |
1 | { lib, stdenv, fetchurl, intltool, gettext, makeWrapper, coreutils, gnused, gnome
  |                                             ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/gparted/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
