From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.hxd: 0.3.1 -> 0.3.2
Date: Tue, 05 Jul 2022 13:56:31 +0000
Message-ID: <180237.rc913830049@nixpkgs.nixlore.dev>
In-Reply-To: <180237.rc913819625@nixpkgs.nixlore.dev>
References: <180237@nixpkgs.nixlore.dev> <180237.rc913819625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180237#discussion_r913830049
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hxd/default.nix b/pkgs/development/ocaml-modules/hxd/default.nix
> @@ -5,22 +5,17 @@
> [...]
>  buildDunePackage rec {
>    pname = "hxd";
> -  version = "0.3.1";
> +  version = "0.3.2";
>  
>    useDune2 = true;
>  
>    minimumOCamlVersion = "4.06";

I was just talking to vbgl (https://github.com/NixOS/nixpkgs/pull/180139#issuecomment-1175047070) about `minimalOCamlVersion` and `duneVersion` being part of configurePhase. As `src` is fetch/unpack, makes sense to keep minimalOCamlVersion and duneVersion after `src` to follow nix phases.
