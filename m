From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: move astro libraries into pkgs/development/libraries/science/astronomy
Date: Wed, 31 Mar 2021 01:10:55 +0000
Message-ID: <118111.rc604528249@nixpkgs.nixlore.dev>
In-Reply-To: <118111.patch.0eb518610678@nixpkgs.nixlore.dev>
References: <118111@nixpkgs.nixlore.dev> <118111.patch.0eb518610678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118111#discussion_r604528249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14782,9 +14782,9 @@ in
> [...]
>    indicator-application-gtk3 = callPackage ../development/libraries/indicator-application/gtk3.nix { };
>  
> -  indilib = callPackage ../development/libraries/indilib { };
> -  indi-3rdparty = callPackage ../development/libraries/indilib/indi-3rdparty.nix { };
> -  indi-full = callPackage ../development/libraries/indilib/indi-full.nix { };
> +  indilib = callPackage ../development/libraries/science/astronomy/indilib { };
> +  indi-3rdparty = callPackage ../development/libraries/science/astronomy/indilib/indi-3rdparty.nix { };
> +  indi-full = callPackage ../development/libraries/science/astronomy/indilib/indi-full.nix { };

This package has no maintainer set.
