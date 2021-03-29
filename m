From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow: 8.1.1 -> 8.1.2
Date: Mon, 29 Mar 2021 21:02:02 +0000
Message-ID: <117962.c809711801@nixpkgs.nixlore.dev>
In-Reply-To: <117962@nixpkgs.nixlore.dev>
References: <117962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117962#issuecomment-809711801
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117962` at 2a2df528 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- invoice2data
- opentsdb
- pig
- spark
- ...

  872 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alloy (alloy5)
- alloy4
- almonds
- anki
- ankisyncd
- ...

  25 packages built successfully:

- actdiag (python38Packages.actdiag)
- blockdiag (python38Packages.blockdiag)
- imgp
- nwdiag (python38Packages.nwdiag)
- python38Packages.aafigure
- python38Packages.bokeh
- python38Packages.clint
- python38Packages.colorcet
- python38Packages.fabulous
- python38Packages.handout
- python38Packages.imageio
- python38Packages.matplotlib
- python38Packages.nose_progressive
- python38Packages.piexif
- python38Packages.pilkit
- python38Packages.pillow
- python38Packages.pillowfight
- python38Packages.pyphotonfile
- python38Packages.pypillowfight
- python38Packages.pytest-mpl
- python38Packages.qrcode
- python38Packages.reportlab
- seqdiag (python38Packages.seqdiag)
- python38Packages.willow
- python38Packages.xpybutil

  19 suggestions:

- warning: unused-argument

Unused argument: `libwebp`.
Near pkgs/development/python-modules/pillow/default.nix:2:46:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                              ^
```
- warning: unused-argument

Unused argument: `buildPythonPackage`.
Near pkgs/development/python-modules/pillow/default.nix:1:16:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/pillow/default.nix:1:8:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |        ^
```
- warning: unused-argument

Unused argument: `isPyPy`.
Near pkgs/development/python-modules/pillow/default.nix:1:47:
```
  |
1 | { lib, stdenv, buildPythonPackage, fetchPypi, isPyPy, isPy3k
  |                                               ^
```
- warning: unused-argument

Unused argument: `lcms2`.
Near pkgs/development/python-modules/pillow/default.nix:2:60:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                            ^
```
- warning: unused-argument

Unused argument: `tk`.
Near pkgs/development/python-modules/pillow/default.nix:2:67:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                   ^
```
- warning: unused-argument

Unused argument: `numpy`.
Near pkgs/development/python-modules/pillow/default.nix:3:44:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                            ^
```
- warning: unused-argument

Unused argument: `libX11`.
Near pkgs/development/python-modules/pillow/default.nix:2:71:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                                       ^
```
- warning: unused-argument

Unused argument: `openjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:3:11:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |           ^
```
- warning: unused-argument

Unused argument: `pyroma`.
Near pkgs/development/python-modules/pillow/default.nix:3:36:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                    ^
```
- warning: unused-argument

Unused argument: `libtiff`.
Near pkgs/development/python-modules/pillow/default.nix:2:37:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                     ^
```
- warning: unused-argument

Unused argument: `libxcb`.
Near pkgs/development/python-modules/pillow/default.nix:3:3:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |   ^
```
- warning: unused-argument

Unused argument: `tcl`.
Near pkgs/development/python-modules/pillow/default.nix:2:55:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                                                       ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pillow/default.nix:3:51:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                                                   ^
```
- warning: unused-argument

Unused argument: `freetype`.
Near pkgs/development/python-modules/pillow/default.nix:2:12:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |            ^
```
- warning: unused-argument

Unused argument: `zlib`.
Near pkgs/development/python-modules/pillow/default.nix:2:31:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                               ^
```
- warning: unused-argument

Unused argument: `olefile`.
Near pkgs/development/python-modules/pillow/default.nix:2:3:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |   ^
```
- warning: unused-argument

Unused argument: `libimagequant`.
Near pkgs/development/python-modules/pillow/default.nix:3:21:
```
  |
3 | , libxcb, openjpeg, libimagequant, pyroma, numpy, pytestCheckHook
  |                     ^
```
- warning: unused-argument

Unused argument: `libjpeg`.
Near pkgs/development/python-modules/pillow/default.nix:2:22:
```
  |
2 | , olefile, freetype, libjpeg, zlib, libtiff, libwebp, tcl, lcms2, tk, libX11
  |                      ^
```
