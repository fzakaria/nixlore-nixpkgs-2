From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: re-establish alphabetical order at top-level
Date: Sun, 19 Mar 2023 21:40:23 +0000
Message-ID: <222055.rc1141475763@nixpkgs.nixlore.dev>
In-Reply-To: <222055.patch.045cf7df320d@nixpkgs.nixlore.dev>
References: <222055@nixpkgs.nixlore.dev> <222055.patch.045cf7df320d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222055#discussion_r1141475763
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -102,24 +106,32 @@ let
>  
>      brr = callPackage ../development/ocaml-modules/brr { };
>  
> +    buildDunePackage = callPackage ../build-support/ocaml/dune.nix {}; # Libs
> +
> +    buildOasisPackage = callPackage ../build-support/ocaml/oasis.nix { }; # Libs
> +

Those are better kept out of order (IMHO).
