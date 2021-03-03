From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.afdko: 3.5.1 -> 3.6.2
Date: Wed, 03 Mar 2021 12:21:43 +0000
Message-ID: <114833.rc586371782@nixpkgs.nixlore.dev>
In-Reply-To: <114833.patch.963aba6f5339@nixpkgs.nixlore.dev>
References: <114833@nixpkgs.nixlore.dev> <114833.patch.963aba6f5339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114833#discussion_r586371782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -1,37 +1,22 @@
> -{ lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder, python
> +{ lib, stdenv, buildPythonPackage, fetchPypi, fetchpatch, pythonOlder

```suggestion
{ lib, stdenv, buildPythonPackage, fetchPypi, pythonOlder
```
