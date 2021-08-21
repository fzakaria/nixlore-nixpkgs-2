From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Sat, 21 Aug 2021 17:53:14 +0000
Message-ID: <132900.rc693382813@nixpkgs.nixlore.dev>
In-Reply-To: <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev> <132900.patch.e41b0b50b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#discussion_r693382813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtorcon/default.nix b/pkgs/development/python-modules/txtorcon/default.nix
> @@ -1,12 +1,13 @@
> -{lib, buildPythonPackage, fetchPypi, isPy3k, incremental, ipaddress, twisted
> +{ lib, python3Packages, fetchpatch, fetchPypi, isPy3k, incremental, ipaddress, twisted
>  , automat, zope_interface, idna, pyopenssl, service-identity, pytest, mock, lsof
>  , GeoIP, isPy27}:
>  
> -buildPythonPackage rec {
> +python3Packages.buildPythonPackage rec {

```suggestion
buildPythonPackage rec {
```
