From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.*: unbreak glirc/matterhorn/QuickCheck/etc
Date: Tue, 24 Nov 2020 14:18:14 +0000
Message-ID: <104770.rc529578638@nixpkgs.nixlore.dev>
In-Reply-To: <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
References: <104770@nixpkgs.nixlore.dev> <104770.patch.a3ccd726ecf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104770#discussion_r529578638
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -826,6 +832,17 @@ self: super: {
>    # https://github.com/aisamanra/config-ini/issues/12
>    config-ini = dontCheck super.config-ini;
>  
> +  config-value = (doJailbreak (overrideCabal super.config-value (drv: {

Same thing here.
