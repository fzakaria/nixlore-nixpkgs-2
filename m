From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: unbreak on Darwin
Date: Wed, 15 Jun 2022 23:22:47 +0000
Message-ID: <177812.rc898552677@nixpkgs.nixlore.dev>
In-Reply-To: <177812.rc898542775@nixpkgs.nixlore.dev>
References: <177812@nixpkgs.nixlore.dev> <177812.rc898542775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177812#discussion_r898552677
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -9,7 +9,7 @@
>    cmake, util-linux, linkFarm, symlinkJoin, which, pybind11, removeReferencesTo,
>  
>    # Build inputs
> -  numactl,
> +  darwin, numactl,

Done.
