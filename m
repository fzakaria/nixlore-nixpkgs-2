From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: 8.1.0 -> 8.1.1
Date: Wed, 03 Mar 2021 00:28:02 +0000
Message-ID: <114909.c789323937@nixpkgs.nixlore.dev>
In-Reply-To: <114909@nixpkgs.nixlore.dev>
References: <114909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114909#issuecomment-789323937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.pillow: log was empty
- python38Packages.pillow: log was empty
- python39Packages.pillow: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.pillow:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/pillow/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |        ^
```
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/python-modules/pillow/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                ^
```
warning: unused-argument
Unused argument: `isPyPy`.
Near pkgs/development/python-modules/pillow/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                                               ^
```
warning: unused-argument
Unused argument: `olefile`.
Near pkgs/development/python-modules/pillow/default.nix:2:3:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |   ^
```
warning: unused-argument
Unused argument: `freetype`.
Near pkgs/development/python-modules/pillow/default.nix:2:12:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |            ^
```
warning: unused-argument
Unused argument: `libjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:2:22:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                      ^
```
warning: unused-argument
Unused argument: `zlib`.
Near pkgs/development/python-modules/pillow/default.nix:2:31:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                               ^
```
warning: unused-argument
Unused argument: `libtiff`.
Near pkgs/development/python-modules/pillow/default.nix:2:37:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                     ^
```
warning: unused-argument
Unused argument: `libwebp`.
Near pkgs/development/python-modules/pillow/default.nix:2:46:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                              ^
```
warning: unused-argument
Unused argument: `tcl`.
Near pkgs/development/python-modules/pillow/default.nix:2:55:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                       ^
```
warning: unused-argument
Unused argument: `lcms2`.
Near pkgs/development/python-modules/pillow/default.nix:2:60:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                            ^
```
warning: unused-argument
Unused argument: `tk`.
Near pkgs/development/python-modules/pillow/default.nix:2:67:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                   ^
```
warning: unused-argument
Unused argument: `libX11`.
Near pkgs/development/python-modules/pillow/default.nix:2:71:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                       ^
```
warning: unused-argument
Unused argument: `libxcb`.
Near pkgs/development/python-modules/pillow/default.nix:3:3:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |   ^
```
warning: unused-argument
Unused argument: `openjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:3:11:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |           ^
```
warning: unused-argument
Unused argument: `libimagequant`.
Near pkgs/development/python-modules/pillow/default.nix:3:21:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                     ^
```
warning: unused-argument
Unused argument: `pyroma`.
Near pkgs/development/python-modules/pillow/default.nix:3:36:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                    ^
```
warning: unused-argument
Unused argument: `numpy`.
Near pkgs/development/python-modules/pillow/default.nix:3:44:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                            ^
```
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pillow/default.nix:3:51:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                                   ^
```
python38Packages.pillow:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/pillow/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |        ^
```
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/python-modules/pillow/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                ^
```
warning: unused-argument
Unused argument: `isPyPy`.
Near pkgs/development/python-modules/pillow/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                                               ^
```
warning: unused-argument
Unused argument: `olefile`.
Near pkgs/development/python-modules/pillow/default.nix:2:3:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |   ^
```
warning: unused-argument
Unused argument: `freetype`.
Near pkgs/development/python-modules/pillow/default.nix:2:12:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |            ^
```
warning: unused-argument
Unused argument: `libjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:2:22:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                      ^
```
warning: unused-argument
Unused argument: `zlib`.
Near pkgs/development/python-modules/pillow/default.nix:2:31:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                               ^
```
warning: unused-argument
Unused argument: `libtiff`.
Near pkgs/development/python-modules/pillow/default.nix:2:37:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                     ^
```
warning: unused-argument
Unused argument: `libwebp`.
Near pkgs/development/python-modules/pillow/default.nix:2:46:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                              ^
```
warning: unused-argument
Unused argument: `tcl`.
Near pkgs/development/python-modules/pillow/default.nix:2:55:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                       ^
```
warning: unused-argument
Unused argument: `lcms2`.
Near pkgs/development/python-modules/pillow/default.nix:2:60:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                            ^
```
warning: unused-argument
Unused argument: `tk`.
Near pkgs/development/python-modules/pillow/default.nix:2:67:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                   ^
```
warning: unused-argument
Unused argument: `libX11`.
Near pkgs/development/python-modules/pillow/default.nix:2:71:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                       ^
```
warning: unused-argument
Unused argument: `libxcb`.
Near pkgs/development/python-modules/pillow/default.nix:3:3:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |   ^
```
warning: unused-argument
Unused argument: `openjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:3:11:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |           ^
```
warning: unused-argument
Unused argument: `libimagequant`.
Near pkgs/development/python-modules/pillow/default.nix:3:21:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                     ^
```
warning: unused-argument
Unused argument: `pyroma`.
Near pkgs/development/python-modules/pillow/default.nix:3:36:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                    ^
```
warning: unused-argument
Unused argument: `numpy`.
Near pkgs/development/python-modules/pillow/default.nix:3:44:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                            ^
```
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pillow/default.nix:3:51:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                                   ^
```
python39Packages.pillow:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/python-modules/pillow/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |        ^
```
warning: unused-argument
Unused argument: `buildPythonPackage`.
Near pkgs/development/python-modules/pillow/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                ^
```
warning: unused-argument
Unused argument: `isPyPy`.
Near pkgs/development/python-modules/pillow/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                                               ^
```
warning: unused-argument
Unused argument: `olefile`.
Near pkgs/development/python-modules/pillow/default.nix:2:3:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |   ^
```
warning: unused-argument
Unused argument: `freetype`.
Near pkgs/development/python-modules/pillow/default.nix:2:12:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |            ^
```
warning: unused-argument
Unused argument: `libjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:2:22:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                      ^
```
warning: unused-argument
Unused argument: `zlib`.
Near pkgs/development/python-modules/pillow/default.nix:2:31:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                               ^
```
warning: unused-argument
Unused argument: `libtiff`.
Near pkgs/development/python-modules/pillow/default.nix:2:37:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                     ^
```
warning: unused-argument
Unused argument: `libwebp`.
Near pkgs/development/python-modules/pillow/default.nix:2:46:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                              ^
```
warning: unused-argument
Unused argument: `tcl`.
Near pkgs/development/python-modules/pillow/default.nix:2:55:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                       ^
```
warning: unused-argument
Unused argument: `lcms2`.
Near pkgs/development/python-modules/pillow/default.nix:2:60:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                            ^
```
warning: unused-argument
Unused argument: `tk`.
Near pkgs/development/python-modules/pillow/default.nix:2:67:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                   ^
```
warning: unused-argument
Unused argument: `libX11`.
Near pkgs/development/python-modules/pillow/default.nix:2:71:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                       ^
```
warning: unused-argument
Unused argument: `libxcb`.
Near pkgs/development/python-modules/pillow/default.nix:3:3:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |   ^
```
warning: unused-argument
Unused argument: `openjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:3:11:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |           ^
```
warning: unused-argument
Unused argument: `libimagequant`.
Near pkgs/development/python-modules/pillow/default.nix:3:21:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                     ^
```
warning: unused-argument
Unused argument: `pyroma`.
Near pkgs/development/python-modules/pillow/default.nix:3:36:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                    ^
```
warning: unused-argument
Unused argument: `numpy`.
Near pkgs/development/python-modules/pillow/default.nix:3:44:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                            ^
```
warning: unused-argument
Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pillow/default.nix:3:51:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                                   ^
```
