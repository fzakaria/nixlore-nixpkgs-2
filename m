From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fonttools: 4.20.0 -> 4.21.1
Date: Sun, 28 Feb 2021 14:11:50 +0000
Message-ID: <114499.c787458697@nixpkgs.nixlore.dev>
In-Reply-To: <114499@nixpkgs.nixlore.dev>
References: <114499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114499#issuecomment-787458697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114499` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- python37Packages.fonttools
- python38Packages.fonttools
- python39Packages.fonttools

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.fonttools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fonttools/default.nix:70:3:
```
   |
70 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python38Packages.fonttools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fonttools/default.nix:70:3:
```
   |
70 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md

python39Packages.fonttools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fonttools/default.nix:70:3:
```
   |
70 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
