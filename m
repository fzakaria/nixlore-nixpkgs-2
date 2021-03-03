From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.2
Date: Wed, 03 Mar 2021 12:46:19 +0000
Message-ID: <114833.c789689872@nixpkgs.nixlore.dev>
In-Reply-To: <114833@nixpkgs.nixlore.dev>
References: <114833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114833#issuecomment-789689872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114833` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build and are new build failures:

- noto-fonts-emoji: log was empty
- python37Packages.afdko: plain log <https://termbin.com/i69a>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/ccc1764fd76d5a9138feddd3cd705567/raw/index.html>
- python37Packages.nototools: log was empty
- python38Packages.afdko: plain log <https://termbin.com/kjqt>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/fdedacf48f318812aef56cd8c0f820e2/raw/index.html>
- python38Packages.nototools: log was empty
- python39Packages.afdko: plain log <https://termbin.com/ervx>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/7de85ef9c685d1bc8159501a4450cd56/raw/index.html>
- python39Packages.nototools: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

noto-fonts-emoji:

warning: unused-argument
Unused argument: `optipng`.
Near pkgs/data/fonts/noto-fonts/default.nix:7:3:
```
  |
7 | , optipng
  |   ^
```
python37Packages.afdko:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/afdko/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder
  |                                               ^
```
python37Packages.nototools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/noto-fonts/tools.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `fs`.
Near pkgs/data/fonts/noto-fonts/tools.nix:3:53:
```
  |
3 | , defcon, fontmath, fontparts, fontpens, fonttools, fs, lxml
  |                                                     ^
```
python38Packages.afdko:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/afdko/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder
  |                                               ^
```
python38Packages.nototools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/noto-fonts/tools.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `fs`.
Near pkgs/data/fonts/noto-fonts/tools.nix:3:53:
```
  |
3 | , defcon, fontmath, fontparts, fontpens, fonttools, fs, lxml
  |                                                     ^
```
python39Packages.afdko:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/afdko/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder
  |                                               ^
```
python39Packages.nototools:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/noto-fonts/tools.nix:73:3:
```
   |
73 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: unused-argument
Unused argument: `fs`.
Near pkgs/data/fonts/noto-fonts/tools.nix:3:53:
```
  |
3 | , defcon, fontmath, fontparts, fontpens, fonttools, fs, lxml
  |                                                     ^
```
