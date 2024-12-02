From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:44:30 +0000
Message-ID: <234651.rc1866206852@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866206852
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -120,7 +120,9 @@ let
>        noDepEntry fullDepEntry packEntry stringAfter;
>      inherit (self.customisation) overrideDerivation makeOverridable
>        callPackageWith callPackagesWith extendDerivation hydraJob
> -      makeScope makeScopeWithSplicing makeScopeWithSplicing';
> +      makeScope makeScopeWithSplicing makeScopeWithSplicing'
> +      extendMkDerivation extendMkDerivationModified adaptMkDerivation adaptMkDerivationModified

Two of these functions aren't in evidence:
```suggestion
      extendMkDerivation adaptMkDerivation
```
