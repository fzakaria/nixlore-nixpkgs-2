From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 30 Jun 2022 17:25:27 +0000
Message-ID: <119132.rc911282489@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc780846116@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc780846116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r911282489
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -318,7 +318,8 @@ in rec {
>          mv $NIX_BUILD_TOP/temp "$PWD/deps/${pname}"
>          cd $PWD
>  
> -        ln -s ${deps}/deps/${pname}/node_modules "deps/${pname}/node_modules"
> +        cp -r "${deps}/deps/${pname}/node_modules" "deps/${pname}/node_modules"
> +        chmod -R +w "deps/${pname}/node_modules"

@tcitworld That would be of huge help!
