From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FormEncode: 1.3.1 -> 2.0.0
Date: Thu, 26 Nov 2020 02:55:20 +0000
Message-ID: <100194.rc530745323@nixpkgs.nixlore.dev>
In-Reply-To: <100194.patch.d6d6dd1a68c5@nixpkgs.nixlore.dev>
References: <100194@nixpkgs.nixlore.dev> <100194.patch.d6d6dd1a68c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100194#discussion_r530745323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/FormEncode/default.nix b/pkgs/development/python-modules/FormEncode/default.nix
> @@ -1,24 +1,26 @@
> -{ stdenv, buildPythonPackage, fetchPypi, dnspython, pycountry, nose }:
> +{ stdenv, buildPythonPackage, fetchPypi, dnspython, pycountry, nose, setuptools_scm, six }:
>  
>  buildPythonPackage rec {
>    pname = "FormEncode";
> -  version = "1.3.1";
> +  version = "2.0.0";

```suggestion
  version = "2.0.0";
  
  disabled = isPy27;
```
