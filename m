From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.6 -> 3.3.8
Date: Wed, 26 Aug 2020 09:12:29 +0000
Message-ID: <96328.rc477153630@nixpkgs.nixlore.dev>
In-Reply-To: <96328.patch.902fc27148a2@nixpkgs.nixlore.dev>
References: <96328@nixpkgs.nixlore.dev> <96328.patch.902fc27148a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96328#discussion_r477153630
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
> @@ -2,13 +2,15 @@
> [...]
>  buildDunePackage rec {
>    pname = "merlin";
> -  version = "3.3.6";
> +  version = "3.3.7";
>  
>    minimumOCamlVersion = "4.02.1";
>  
> +  useDune2 = true;

This change is not expected, is it? It might be worth reporting the issue upstream…
