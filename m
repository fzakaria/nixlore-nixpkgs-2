From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Tue, 14 Mar 2023 19:06:03 +0000
Message-ID: <220894.rc1136061306@nixpkgs.nixlore.dev>
In-Reply-To: <220894.rc1136055475@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev> <220894.rc1136055475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#discussion_r1136061306
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1701,7 +1701,9 @@ in let inherit (pkgs) callPackage; in rec
>  
>    ocamlPackages_5_0 = mkOcamlPackages (callPackage ../development/compilers/ocaml/5.0.nix { });
>  
> -  ocamlPackages_latest = ocamlPackages_5_0;
> +  ocamlPackages_5 = ocamlPackages_5_0;

What should `ocamlPackages_5` mean when `ocaml-ng.ocamlPackages` and `ocaml-ng.ocamlPackages_latest` both reach 5.0? For example, the first being 5.0 and the second 5.2.
