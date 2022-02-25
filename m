From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Fri, 25 Feb 2022 20:39:07 +0000
Message-ID: <161723.rc815140531@nixpkgs.nixlore.dev>
In-Reply-To: <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev> <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#discussion_r815140531
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -363,6 +365,39 @@ self: super: {
> [...]
> +  }) super.gray-code;
> +
> +  hs-rqlite = doJailbreak super.hs-rqlite;
> +
> +  hjsonpointer = doJailbreak super.hjsonpointer;
> +  hjsonschema = doJailbreak (dontCheck super.hjsonschema);
> +
> +  bech32 = overrideCabal (drv: {

This would typically go into `configuration-nix.nix`.
