From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Tue, 30 Aug 2022 15:20:12 +0000
Message-ID: <188280.rc958621898@nixpkgs.nixlore.dev>
In-Reply-To: <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r958621898
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
> @@ -1,26 +1,46 @@
> [...]
>  , sphinxcontrib_httpdomain
>  }:
>  
>  buildPythonPackage rec {
>    pname = "sphinxcontrib-openapi";
> -  version = "0.7.0";
> +  version = "unstable-2022-08-26";
>    disabled = isPy27;

This shoudl be pythonOlder "3.6"
