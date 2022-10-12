From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_variants_conv: 0.14.2 -> 0.15.0
Date: Wed, 12 Oct 2022 11:18:09 +0000
Message-ID: <165047.rc993325321@nixpkgs.nixlore.dev>
In-Reply-To: <165047.rc989932863@nixpkgs.nixlore.dev>
References: <165047@nixpkgs.nixlore.dev> <165047.rc989932863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165047#discussion_r993325321
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
> @@ -465,7 +465,7 @@ with self;
>  
>    ppx_fields_conv = janePackage {
>      pname = "ppx_fields_conv";
> -    version = "0.14.2";
> +    version = "0.15.0";
>      hash = "1zwirwqry24b48bg7d4yc845hvcirxyymzbw95aaxdcck84d30n8";

It is in file 0.14.nix shouldn't we create a 0.15.nix ? with the corresponding janePackage_0.15.nix ?
