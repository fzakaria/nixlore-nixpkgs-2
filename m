From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Samuela/jupyter stuff
Date: Wed, 04 May 2022 20:07:01 +0000
Message-ID: <171563.rc865299019@nixpkgs.nixlore.dev>
In-Reply-To: <171563.patch.e64b37de8c23@nixpkgs.nixlore.dev>
References: <171563@nixpkgs.nixlore.dev> <171563.patch.e64b37de8c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171563#discussion_r865299019
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -1,34 +1,37 @@
> [...]
> +, traitlets
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nbconvert";
> -  version = "6.4.5";
> +  version = "6.5.0";
> +  format = "setuptools";

can we use pyproject?
