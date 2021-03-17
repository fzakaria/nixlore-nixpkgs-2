From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] pythonPackages.python-dateutil: modernize expression
Date: Wed, 17 Mar 2021 21:21:27 +0000
Message-ID: <116657.rc596391479@nixpkgs.nixlore.dev>
In-Reply-To: <116657.patch.928aeb268681@nixpkgs.nixlore.dev>
References: <116657@nixpkgs.nixlore.dev> <116657.patch.928aeb268681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116657#discussion_r596391479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateutil/default.nix b/pkgs/development/python-modules/dateutil/default.nix
> @@ -1,4 +1,10 @@
> -{ lib, buildPythonPackage, fetchPypi, six, setuptools_scm, pytest }:
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, setuptools_scm

```suggestion
, setuptools-scm
```
