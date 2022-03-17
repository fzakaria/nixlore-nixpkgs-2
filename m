From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 17 Mar 2022 15:46:54 +0000
Message-ID: <162374.rc829206670@nixpkgs.nixlore.dev>
In-Reply-To: <162374.rc825279290@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev> <162374.rc825279290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#discussion_r829206670
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -55,7 +55,7 @@ in
>  , changelog ? null
>  , mainProgram ? null
>  , doCoverage ? false
> -, doHaddock ? !(ghc.isHaLVM or false)
> +, doHaddock ? !(ghc.isHaLVM or false) && ghc.hasHaddock

Yeah, definitely, the package sets are still around and work for the most part and they should behave like the default ones as much as possible!
