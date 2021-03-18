From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nss: 3.62 -> 3.63
Date: Thu, 18 Mar 2021 22:24:12 +0000
Message-ID: <116771.c802348691@nixpkgs.nixlore.dev>
In-Reply-To: <116771@nixpkgs.nixlore.dev>
References: <116771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116771#issuecomment-802348691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116771` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- cacert
- nspr
- nss

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

cacert:

warning: unused-argument
Unused argument: `nss`.
Near pkgs/data/misc/cacert/default.nix:1:26:
```
  |
1 | { lib, stdenv, fetchurl, nss, python3
  |                          ^
```
