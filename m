From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 20:23:07 +0000
Message-ID: <189099.rc1160225369@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160225369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3703,6 +3703,8 @@ with pkgs;
>  
>    dconf = callPackage ../development/libraries/dconf { };
>  
> +  dconf-utils = callPackage ../development/libraries/dconf/utils.nix { };

This is very tiny, please move it into dconf itself.
