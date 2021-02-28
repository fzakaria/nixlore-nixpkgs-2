From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geos: 3.9.0 -> 3.9.1, python3Packages.shapely: fix build
Date: Sun, 28 Feb 2021 15:37:23 +0000
Message-ID: <114578.c787471280@nixpkgs.nixlore.dev>
In-Reply-To: <114578@nixpkgs.nixlore.dev>
References: <114578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114578#issuecomment-787471280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114578` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- geos
- python38Packages.shapely
- python39Packages.shapely

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

geos:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/geos/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
