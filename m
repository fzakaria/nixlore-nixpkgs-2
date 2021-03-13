From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Rtree: fix build
Date: Sat, 13 Mar 2021 02:25:08 +0000
Message-ID: <116128.rc593545115@nixpkgs.nixlore.dev>
In-Reply-To: <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
References: <116128@nixpkgs.nixlore.dev> <116128.patch.a063e7696635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116128#discussion_r593545115
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Rtree/default.nix b/pkgs/development/python-modules/Rtree/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, buildPythonPackage, fetchPypi, libspatialindex, numpy }:
> +{ lib, stdenv, buildPythonPackage, fetchPypi, libspatialindex, numpy, pytestCheckHook }:

Can you convert that to one input per line? This improves diffing and merging.

```suggestion
{ lib
, stdenv
, buildPythonPackage
, fetchPypi
, libspatialindex
, numpy
, pytestCheckHook
}:
```
