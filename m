From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdftotext: 2.2.1 -> 2.2.2
Date: Fri, 26 Nov 2021 12:37:25 +0000
Message-ID: <147181.c979948574@nixpkgs.nixlore.dev>
In-Reply-To: <147181@nixpkgs.nixlore.dev>
References: <147181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147181#issuecomment-979948574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 147181` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python38Packages.pdftotext
- python39Packages.pdftotext

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.pdftotext:

error: build log of '/nix/store/xjrmdia1j3jn6zczwwmcrp1qamp778n4-python3.8-pdftotext-2.2.2' is not available
When evaluating attribute ‘python38Packages.pdftotext’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/pdftotext/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, poppler }:
  |        ^
```
python39Packages.pdftotext:

error: build log of '/nix/store/7ys9fdywbhfa6xsrsynil175r4k8advd-python3.9-pdftotext-2.2.2' is not available
When evaluating attribute ‘python39Packages.pdftotext’:
warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/pdftotext/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, poppler }:
  |        ^
```
