From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_gen_rec: 1.1.0 -> 2.0.0
Date: Sun, 06 Jun 2021 08:37:30 +0000
Message-ID: <125846.rc646097657@nixpkgs.nixlore.dev>
In-Reply-To: <125846.rc646072499@nixpkgs.nixlore.dev>
References: <125846@nixpkgs.nixlore.dev> <125846.rc646072499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125846#discussion_r646097657
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix b/pkgs/development/ocaml-modules/ppx_gen_rec/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +{ lib, fetchurl, buildDunePackage, ppxlib }:
>  
>  buildDunePackage rec {
>    pname = "ppx_gen_rec";
> -  version = "1.1.0";
> +  version = "2.0.0";
>  
>    useDune2 = true;

I have added minimumOCamlVersion.
