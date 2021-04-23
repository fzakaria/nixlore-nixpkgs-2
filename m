From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 23 Apr 2021 20:02:44 +0000
Message-ID: <120249.rc619467173@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc618927268@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc618927268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r619467173
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
> @@ -76,6 +76,10 @@ rec {
>     */
>    dontHaddock = drv: overrideCabal drv (drv: { doHaddock = false; });
>  
> +  /* setBuildTarget let's you specify which parts of the package to build
> +   */
> +  setBuildTarget = buildTarget: drv: overrideCabal drv (drv: { inherit buildTarget; });

Done!
