From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pybtex: add missing setuptools dependency
Date: Wed, 21 Jul 2021 23:44:58 +0000
Message-ID: <130944.rc674415219@nixpkgs.nixlore.dev>
In-Reply-To: <130944.patch.4ddea51be2fc@nixpkgs.nixlore.dev>
References: <130944@nixpkgs.nixlore.dev> <130944.patch.4ddea51be2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130944#discussion_r674415219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
> @@ -1,11 +1,21 @@
> [...]
> +, setuptools
> +}:
>  
>  buildPythonPackage rec {
>    version = "0.24.0";
>    pname = "pybtex";
>  
>    doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "pybtex" ];

```
