From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Mon, 13 Mar 2023 12:11:24 +0000
Message-ID: <220894.rc1133834758@nixpkgs.nixlore.dev>
In-Reply-To: <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev> <220894.patch.4ce92795035c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#discussion_r1133834758
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15578,6 +15578,7 @@ with pkgs;
>  
>    ocaml-ng = callPackage ./ocaml-packages.nix { };
>    ocaml = ocamlPackages.ocaml;
> +  ocaml50 = ocaml-ng.ocamlPackages_5_0.ocaml;

```suggestion
  ocaml_5 = ocaml-ng.ocamlPackages_5.ocaml;
```
