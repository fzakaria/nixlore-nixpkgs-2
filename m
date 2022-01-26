From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-basic-release-checks: recurse into package sets
Date: Wed, 26 Jan 2022 16:06:34 +0000
Message-ID: <156870.rc792797290@nixpkgs.nixlore.dev>
In-Reply-To: <156870.patch.7db5e18e0cf7@nixpkgs.nixlore.dev>
References: <156870@nixpkgs.nixlore.dev> <156870.patch.7db5e18e0cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156870#discussion_r792797290
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -140,7 +140,7 @@ self: super: builtins.intersectAttrs super {
>  
>    hs-mesos = overrideCabal (drv: {

Just delete the entire override and add `hs-mesos` to `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`, please.
