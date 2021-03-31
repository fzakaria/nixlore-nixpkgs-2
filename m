From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: move astro libraries into pkgs/development/libraries/science/astronomy
Date: Wed, 31 Mar 2021 01:10:37 +0000
Message-ID: <118111.rc604528156@nixpkgs.nixlore.dev>
In-Reply-To: <118111.patch.0eb518610678@nixpkgs.nixlore.dev>
References: <118111@nixpkgs.nixlore.dev> <118111.patch.0eb518610678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118111#discussion_r604528156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17618,7 +17618,7 @@ in
>  
>    waylandpp = callPackage ../development/libraries/waylandpp { };
>  
> -  wcslib = callPackage ../development/libraries/wcslib { };
> +  wcslib = callPackage ../development/libraries/science/astronomy/wcslib { };

This package has no maintainer set.
