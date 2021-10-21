From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.alectryon: 1.3.1 -> 1.4.0
Date: Thu, 21 Oct 2021 20:51:30 +0000
Message-ID: <141740.rc734036977@nixpkgs.nixlore.dev>
In-Reply-To: <141740.patch.536c98518720@nixpkgs.nixlore.dev>
References: <141740@nixpkgs.nixlore.dev> <141740.patch.536c98518720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141740#discussion_r734036977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/alectryon/default.nix b/pkgs/development/python-modules/alectryon/default.nix
> @@ -1,23 +1,16 @@
> -{ lib, buildPythonPackage, fetchPypi, fetchpatch
> +{ lib, buildPythonPackage, fetchPypi
>  , pygments, dominate, beautifulsoup4, docutils, sphinx }:
>  
>  buildPythonPackage rec {
>    pname = "alectryon";
>    owner = "cpitclaudel";

```suggestion
```
I don't think that is used anywhere.
