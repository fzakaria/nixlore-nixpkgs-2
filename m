From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Hydra updates
Date: Tue, 01 Mar 2022 19:55:17 +0000
Message-ID: <160202.rc817094847@nixpkgs.nixlore.dev>
In-Reply-To: <160202.rc817076899@nixpkgs.nixlore.dev>
References: <160202@nixpkgs.nixlore.dev> <160202.rc817076899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160202#discussion_r817094847
X-GitHub-Login: lovesegfault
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

Is there a good reason to be using 2_4? I imagine this should just be the latest stable?
