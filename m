From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Fri, 19 Feb 2021 18:03:23 +0000
Message-ID: <113406.c782241330@nixpkgs.nixlore.dev>
In-Reply-To: <113406@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#issuecomment-782241330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113406` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python39Packages.geoip2
- python39Packages.sopel

10 packages built:

- python37Packages.geoip2
- python37Packages.mocket
- python37Packages.pook
- python37Packages.sopel
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.pook
- python38Packages.sopel
- python39Packages.mocket
- python39Packages.pook

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.geoip2:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoip2/default.nix:39:5:
```
   |
39 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `mock`.
Near pkgs/development/python-modules/geoip2/default.nix:4:3:
```
  |
4 | , mock
  |   ^
```
python37Packages.sopel:

Unused argument: `python`.
Near pkgs/development/python-modules/sopel/default.nix:9:3:
```
  |
9 | , python
  |   ^
```
python38Packages.geoip2:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/geoip2/default.nix:39:5:
```
   |
39 |     maintainers = with maintainers; [ ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Unused argument: `mock`.
Near pkgs/development/python-modules/geoip2/default.nix:4:3:
```
  |
4 | , mock
  |   ^
```
python38Packages.sopel:

Unused argument: `python`.
Near pkgs/development/python-modules/sopel/default.nix:9:3:
```
  |
9 | , python
  |   ^
```
