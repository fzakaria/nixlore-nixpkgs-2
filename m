From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Wed, 17 Feb 2021 14:09:00 +0000
Message-ID: <104694.c780581043@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-780581043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 104694` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- python37Packages.kivy
- python37Packages.kivy-garden
- python38Packages.kivy
- python38Packages.kivy-garden
- python39Packages.kivy
- python39Packages.kivy-garden

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.kivy:

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/kivy/default.nix:2:34:
```
  |
2 | , buildPythonPackage, fetchPypi, fetchpatch
  |                                  ^
```
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/kivy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python38Packages.kivy:

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/kivy/default.nix:2:34:
```
  |
2 | , buildPythonPackage, fetchPypi, fetchpatch
  |                                  ^
```
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/kivy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
python39Packages.kivy:

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/kivy/default.nix:2:34:
```
  |
2 | , buildPythonPackage, fetchPypi, fetchpatch
  |                                  ^
```
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/kivy/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
