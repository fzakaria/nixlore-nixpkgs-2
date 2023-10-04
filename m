From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:34:17 +0000
Message-ID: <258863.rc1346428717@nixpkgs.nixlore.dev>
In-Reply-To: <258863.r1658419087@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.r1658419087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346428717
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21056,6 +21056,8 @@ with pkgs;
>  
>    coin3d = callPackage ../development/libraries/coin3d { };
>  
> +  costa = callPackage ../development/libraries/science/math/costa { };

New packages should be put in the /by-name tree and not be listed in `all-packages.nix` anymore. See: https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md
