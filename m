From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocamlgraph: 1.8.8 -> 2.0.0
Date: Sat, 19 Jun 2021 21:16:37 +0000
Message-ID: <126703.rc654841155@nixpkgs.nixlore.dev>
In-Reply-To: <126703.rc654837185@nixpkgs.nixlore.dev>
References: <126703@nixpkgs.nixlore.dev> <126703.rc654837185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126703#discussion_r654841155
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlgraph/default.nix b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
> @@ -1,39 +1,25 @@
> [...]
> -}:
> +{ lib, fetchurl, buildDunePackage, stdlib-shims }:
>  
> -stdenv.mkDerivation rec {
> +buildDunePackage rec {
>    pname = "ocamlgraph";
> -  version = "1.8.8";
> +  version = "2.0.0";

Done
