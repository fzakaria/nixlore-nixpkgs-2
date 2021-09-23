From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: Add `variantSuffix`, fix `musl`+`integer-simple`
Date: Thu, 23 Sep 2021 18:10:47 +0000
Message-ID: <138524.rc715038978@nixpkgs.nixlore.dev>
In-Reply-To: <138524.rc712311811@nixpkgs.nixlore.dev>
References: <138524@nixpkgs.nixlore.dev> <138524.rc712311811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138524#discussion_r715038978
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -139,7 +145,7 @@ in
>  stdenv.mkDerivation rec {
>    inherit version;
>  
> -  name = "ghc-${version}-binary";
> +  name = "ghc-${version}-binary${binDistUsed.variantSuffix}";

This was done in #139164 which I've already merged into `haskell-updates` (with the variant suffix changes as well).
