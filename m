From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:11:57 +0000
Message-ID: <138479.rc711996475@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.042eebd8d91c@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.042eebd8d91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711996475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -1,8 +1,9 @@
> [...]
> -, protobuf, qtbase, qtsensors, qca-qt5, qtkeychain, qscintilla, qtserialport
> -, qtxmlpatterns, withGrass ? true, grass, withWebKit ? true, qtwebkit }:
> +{ mkDerivation, lib, fetchFromGitHub, fetchpatch, cmake, ninja, flex, bison
> +, proj, geos, xlibsWrapper, sqlite, gsl, qwt, fcgi, python3Packages
> +, libspatialindex, libspatialite, postgresql, txt2tags, openssl, libzip, hdf5
> +, netcdf, exiv2, protobuf, qtbase, qtsensors, qca-qt5, qtkeychain, qscintilla
> +, qtserialport, qtxmlpatterns, withGrass ? true, grass, withWebKit ? true
> +, qtwebkit }:

Instead of reflowing this with every change it should be formatted to be one input per line.
