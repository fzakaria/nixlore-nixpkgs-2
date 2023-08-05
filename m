From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 05 Aug 2023 11:39:17 +0000
Message-ID: <119132.rc1285029195@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc1285021474@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc1285021474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r1285029195
X-GitHub-Login: happysalada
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

Couldnt that step from yarn2nix be overriden ?

Thanks for bringing this to my attention.

The other solution would be to add an option in yarn2nix that defaults to not removing this.
