From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Thu, 19 Aug 2021 17:28:56 +0000
Message-ID: <134745.rc692342401@nixpkgs.nixlore.dev>
In-Reply-To: <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev> <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#discussion_r692342401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omegaconf/default.nix b/pkgs/development/python-modules/omegaconf/default.nix
> @@ -1,20 +1,24 @@
> [...]
> +, pytestCheckHook, pyyaml, isPy27, jre_minimal, antlr4-python3-runtime }:
>  
>  buildPythonPackage rec {
>    pname = "omegaconf";
> -  version = "1.4.1";
> +  version = "2.1.0";
> +
> +  disabled = isPy27;

Please use pythonOlder.
