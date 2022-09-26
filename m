From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 18:48:16 +0000
Message-ID: <188389.rc980387917@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r980387917
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,23 +1,20 @@
> -{ lib, fetchurl, buildDunePackage, bigarray-compat, alcotest, ocaml }:
> +{ lib, fetchurl, buildDunePackage, fmt, alcotest, crowbar }:
>  
>  buildDunePackage rec {
>    pname = "cstruct";
> -  version = "6.0.1";
> +  version = "6.1.0";

6.1.1 is out.
https://github.com/mirage/ocaml-cstruct/releases/tag/v6.1.1
Any particular reason to use 6.1.0?
