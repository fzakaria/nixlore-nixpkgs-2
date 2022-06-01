From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlformat: 0.21.0 -> 0.22.4
Date: Wed, 01 Jun 2022 14:59:13 +0000
Message-ID: <175670.rc886913201@nixpkgs.nixlore.dev>
In-Reply-To: <175670.rc886420928@nixpkgs.nixlore.dev>
References: <175670@nixpkgs.nixlore.dev> <175670.rc886420928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175670#discussion_r886913201
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
> @@ -72,5 +72,9 @@ rec {
> [...]
>    };
>  
> -  ocamlformat = ocamlformat_0_21_0;
> +  ocamlformat_0_22_4 = mkOCamlformat {
> +    version = "0.22.4";
> +  };
> +
> +  ocamlformat = ocamlformat_0_22_4;

Instead of keeping older versions, give a try to what vbgl suggested.
Or likely the next person upgrading this package will keep up this format.
