From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morph: 1.6.0 -> 1.7.0
Date: Fri, 22 Apr 2022 13:33:10 +0000
Message-ID: <169708.c1106521253@nixpkgs.nixlore.dev>
In-Reply-To: <169708@nixpkgs.nixlore.dev>
References: <169708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169708#issuecomment-1106521253
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 169708` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- morph

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

morph:

got build log for '/nix/store/q831phfbvadx4y2gkli6axaca930y8pj-morph-1.7.0' from 'daemon'
When evaluating attribute ‘morph’:
warning: unused-argument
Unused argument: `go-bindata`.
Near pkgs/tools/package-management/morph/default.nix:1:35:
```
  |
1 | { buildGoModule, fetchFromGitHub, go-bindata, openssh, makeWrapper, lib }:
  |                                   ^
```
warning: unused-argument
Unused argument: `openssh`.
Near pkgs/tools/package-management/morph/default.nix:1:47:
```
  |
1 | { buildGoModule, fetchFromGitHub, go-bindata, openssh, makeWrapper, lib }:
  |                                               ^
```
warning: unused-argument
Unused argument: `makeWrapper`.
Near pkgs/tools/package-management/morph/default.nix:1:56:
```
  |
1 | { buildGoModule, fetchFromGitHub, go-bindata, openssh, makeWrapper, lib }:
  |                                                        ^
```
