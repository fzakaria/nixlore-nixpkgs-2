From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Wed, 29 Dec 2021 09:53:40 +0000
Message-ID: <145807.rc776241375@nixpkgs.nixlore.dev>
In-Reply-To: <145807.patch.a959d8079787@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev> <145807.patch.a959d8079787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#discussion_r776241375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml/default.nix b/pkgs/development/python-modules/pyyaml/default.nix
> @@ -1,32 +1,32 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "PyYAML";
> -  version = "5.4.1.1";
> +  version = "6.0";
> +
> +  disabled = pythonOlder "3.6";

This breaks NixOps.
cc @NixOS/nixops-committers
