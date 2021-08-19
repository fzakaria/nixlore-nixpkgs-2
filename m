From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.omegaconf: 1.4.1 -> 2.1.0
Date: Thu, 19 Aug 2021 17:28:06 +0000
Message-ID: <134745.rc692341824@nixpkgs.nixlore.dev>
In-Reply-To: <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
References: <134745@nixpkgs.nixlore.dev> <134745.patch.6ae24c90f0b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134745#discussion_r692341824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydra/default.nix b/pkgs/development/python-modules/hydra/default.nix
> @@ -1,24 +1,26 @@
> [...]
> +, importlib-resources, omegaconf, jre_headless, antlr4-python3-runtime }:
>  
>  buildPythonPackage rec {
>    pname = "hydra";
> -  version = "0.11.3";
> +  version = "1.1.0";
> +
> +  disabled = isPy27;

Please use pythonOlder.
