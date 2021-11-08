From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.sunpy: upgrade and fix build
Date: Mon, 08 Nov 2021 14:46:46 +0000
Message-ID: <144276.rc744794105@nixpkgs.nixlore.dev>
In-Reply-To: <144276.patch.8dd4d7eedd58@nixpkgs.nixlore.dev>
References: <144276@nixpkgs.nixlore.dev> <144276.patch.8dd4d7eedd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144276#discussion_r744794105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyerfa/default.nix b/pkgs/development/python-modules/pyerfa/default.nix
> @@ -10,17 +11,25 @@
>  buildPythonPackage rec {
>    pname = "pyerfa";
>    format = "pyproject";
> -  version = "1.7.1.1";
> +  version = "2.0.0";
>  
>    doCheck = false;

We should add a pythonImportsCheck here.
