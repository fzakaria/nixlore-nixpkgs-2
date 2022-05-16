From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra-unstable: 2022-02-07 -> 2022-05-03
Date: Mon, 16 May 2022 06:33:13 +0000
Message-ID: <173218.rc873365802@nixpkgs.nixlore.dev>
In-Reply-To: <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
References: <173218@nixpkgs.nixlore.dev> <173218.patch.e9e0ab3a03e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173218#discussion_r873365802
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17864,7 +17864,7 @@ with pkgs;
>  
>    hwloc = callPackage ../development/libraries/hwloc {};
>  
> -  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { nix = nixVersions.nix_2_6; };
> +  hydra_unstable = callPackage ../development/tools/misc/hydra/unstable.nix { };

I think it still makes sense to keep pinning nix, because sometimes bindings can break due to updates in nix.
