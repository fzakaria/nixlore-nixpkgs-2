From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 05 Aug 2023 11:00:07 +0000
Message-ID: <119132.rc1285021474@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1285021474
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -343,7 +343,12 @@ in rec {
>          mv $NIX_BUILD_TOP/temp "$PWD/deps/${package.name}"
>          cd $PWD
>  
> -        ln -s ${deps}/deps/${package.name}/node_modules "deps/${package.name}/node_modules"
> +        # TODO: Use

@happysalada As much as I'd like to get this merged, this is still a remaining issue that will break other packages using yarn2nix.
