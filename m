From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.environs: 9.3.4 -> 9.3.5
Date: Mon, 15 Nov 2021 08:58:51 +0000
Message-ID: <146091.rc749117225@nixpkgs.nixlore.dev>
In-Reply-To: <146091.patch.6997347f4542@nixpkgs.nixlore.dev>
References: <146091@nixpkgs.nixlore.dev> <146091.patch.6997347f4542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146091#discussion_r749117225
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/environs/default.nix b/pkgs/development/python-modules/environs/default.nix
> @@ -12,7 +12,7 @@
>  
>  buildPythonPackage rec {
>    pname = "environs";
> -  version = "9.3.4";
> +  version = "9.3.5";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

I'm not sure this is needed, because the oldest Python3 version in nixpkgs is 3.7.
