From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rcs: Fix build failure
Date: Tue, 19 Apr 2022 11:58:54 +0000
Message-ID: <169299.c1102552530@nixpkgs.nixlore.dev>
In-Reply-To: <169299@nixpkgs.nixlore.dev>
References: <169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169299#issuecomment-1102552530
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169299` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- rcs
- src

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rcs:

got build log for '/nix/store/8idy6fjfy7vzq80kfha4nypmmh182nds-rcs-5.10.1' from 'daemon'
When evaluating attribute ‘rcs’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/rcs/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, fetchpatch, buildPackages, diffutils, ed, lzip }:
  |                          ^
```
