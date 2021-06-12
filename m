From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.magic-mime: 1.0.0 -> 1.1.3
Date: Sat, 12 Jun 2021 15:56:03 +0000
Message-ID: <125858.rc650406901@nixpkgs.nixlore.dev>
In-Reply-To: <125858.rc650403724@nixpkgs.nixlore.dev>
References: <125858@nixpkgs.nixlore.dev> <125858.rc650403724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125858#discussion_r650406901
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic-mime/default.nix b/pkgs/development/ocaml-modules/magic-mime/default.nix
> @@ -1,27 +1,23 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ ocaml findlib ocamlbuild ];
> -  buildInputs = [ findlib ];
> -  configurePlatforms = [];
> -
> -  createFindlibDestdir = true;
> +  minimumOCamlVersion = "4.03";

Sure. From now on will use `minimalOCamlVersion`.
