From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Tue, 14 Mar 2023 21:25:25 +0000
Message-ID: <220894.rc1136225985@nixpkgs.nixlore.dev>
In-Reply-To: <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev> <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#discussion_r1136225985
X-GitHub-Login: superherointj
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
> +
> +  ocamlPackages_latest = ocamlPackages_5;

```suggestion
```
Latest is unnecessary because default is/should be latest.
What is actually needed is to bump default to latest.

@GabrielDougherty I'm sorry for the back and forth. Thinking is hard.
