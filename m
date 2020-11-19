From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openafs 1.9 init and 1.6 deprecation
Date: Thu, 19 Nov 2020 10:22:07 +0000
Message-ID: <104105.rc526748377@nixpkgs.nixlore.dev>
In-Reply-To: <104105.rc526726552@nixpkgs.nixlore.dev>
References: <104105@nixpkgs.nixlore.dev> <104105.rc526726552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104105#discussion_r526748377
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17024,8 +17024,10 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
>  
>    openbgpd = callPackage ../servers/openbgpd { };
>  
> -  openafs = callPackage ../servers/openafs/1.6 { tsmbac = null; ncurses = null; };
>    openafs_1_8 = callPackage ../servers/openafs/1.8 { tsmbac = null; ncurses = null; };
> +  openafs_1_9 = callPackage ../servers/openafs/1.9 { tsmbac = null; ncurses = null; };
> +  # Current stable release; don't backport release updates!

Minor release updates, like from 1.6 to 1.8.
