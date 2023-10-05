From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 09:12:52 +0000
Message-ID: <258863.rc1347073317@nixpkgs.nixlore.dev>
In-Reply-To: <258863.rc1346428717@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.rc1346428717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1347073317
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21056,6 +21056,8 @@ with pkgs;
>  
>    coin3d = callPackage ../development/libraries/coin3d { };
>  
> +  costa = callPackage ../development/libraries/science/math/costa { };

Ah good to know. Didn't notice at all :smile:
