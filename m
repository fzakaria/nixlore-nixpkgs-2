From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: re-establish alphabetical order at top-level
Date: Sun, 19 Mar 2023 18:22:41 +0000
Message-ID: <222055.rc1141440861@nixpkgs.nixlore.dev>
In-Reply-To: <222055.rc1141439783@nixpkgs.nixlore.dev>
References: <222055@nixpkgs.nixlore.dev> <222055.rc1141439783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222055#discussion_r1141440861
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -58,28 +58,34 @@ let
> [...]
>      bheap = callPackage ../development/ocaml-modules/bheap { };
>  
>      bigarray-compat = callPackage ../development/ocaml-modules/bigarray-compat { };
>  
>      bigarray-overlap = callPackage ../development/ocaml-modules/bigarray-overlap { };
>  
> -    bigstringaf = callPackage ../development/ocaml-modules/bigstringaf { };
> +    biniou = callPackage ../development/ocaml-modules/biniou { };

Thanks!
