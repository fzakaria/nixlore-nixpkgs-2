From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Sat, 19 Nov 2022 21:57:11 +0000
Message-ID: <187636.rc1027148752@nixpkgs.nixlore.dev>
In-Reply-To: <187636.patch.4fc97dce3cfe@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev> <187636.patch.4fc97dce3cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#discussion_r1027148752
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -1,5 +1,13 @@
> -{ lib, stdenv, buildPythonPackage, isPyPy, fetchPypi, pytestCheckHook,
> -  libffi, pkg-config, pycparser
> +{ lib
> +, stdenv
> +, buildPythonPackage
> +, isPyPy
> +, isPy27

```suggestion
```
