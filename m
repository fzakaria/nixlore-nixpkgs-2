From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fix: 20130611 -> 20201120
Date: Sun, 06 Jun 2021 08:53:06 +0000
Message-ID: <125809.rc646099481@nixpkgs.nixlore.dev>
In-Reply-To: <125809.rc646073178@nixpkgs.nixlore.dev>
References: <125809@nixpkgs.nixlore.dev> <125809.rc646073178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125809#discussion_r646099481
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fix/default.nix b/pkgs/development/ocaml-modules/fix/default.nix
> @@ -19,7 +20,7 @@ stdenv.mkDerivation {
>      homepage = "http://gallium.inria.fr/~fpottier/fix/";
>      description = "A simple OCaml module for computing the least solution of a system of monotone equations";
>      license = licenses.cecill-c;
> -    maintainers = [ maintainers.vbgl ];
> +    maintainers = with maintainers; [ vbgl ];
>      platforms = ocaml.meta.platforms or [];

Done
