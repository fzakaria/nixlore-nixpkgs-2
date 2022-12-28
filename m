From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove `inherit (darwin)` in all-packages.nix
Date: Wed, 28 Dec 2022 23:16:20 +0000
Message-ID: <207899.rc1058646021@nixpkgs.nixlore.dev>
In-Reply-To: <207899.rc1057798719@nixpkgs.nixlore.dev>
References: <207899@nixpkgs.nixlore.dev> <207899.rc1057798719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207899#discussion_r1058646021
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -110,7 +110,7 @@ with pkgs;
>      by Hydra.
>    '';
>  
> -  tests = callPackages ../test {};
> +  tests = callPackages ../test { };

Done
