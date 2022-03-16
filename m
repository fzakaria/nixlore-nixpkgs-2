From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Hydra updates
Date: Wed, 16 Mar 2022 18:07:29 +0000
Message-ID: <160202.rc828308082@nixpkgs.nixlore.dev>
In-Reply-To: <160202.rc817076899@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev> <160202.rc817076899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202#discussion_r828308082
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17241,8 +17241,7 @@ with pkgs;
>  
>    hwloc = callPackage ../development/libraries/hwloc {};
>  
> -  inherit (callPackage ../development/tools/misc/hydra { })
> -    hydra-unstable;
> +  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { nix = nix_2_4; };

Currently compatible version is 2.6, until https://github.com/NixOS/hydra/pull/1171/files or some alternative is merged.
