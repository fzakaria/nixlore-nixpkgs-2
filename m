From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 19 -> 20; GHC 9.0.2 -> 9.2.4
Date: Fri, 23 Dec 2022 05:05:46 +0000
Message-ID: <202022.rc1056041321@nixpkgs.nixlore.dev>
In-Reply-To: <202022.patch.f3b87b407534@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev> <202022.patch.f3b87b407534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022#discussion_r1056041321
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -123,11 +126,7 @@ self: super: {
> [...]
> -  exceptions = super.exceptions_0_10_5;
> -
> -  # ghc versions which don‘t match the ghc-lib-parser-ex version need the
> -  # additional dependency to compile successfully.
> -  ghc-lib-parser-ex = addBuildDepend self.ghc-lib-parser super.ghc-lib-parser-ex;
> +  exceptions = super.exceptions_0_10_7;
>  
>    ormolu = super.ormolu_0_2_0_0;

@cdepillabout Do you think we should switch the ormolu version to 0.5.0.1 instead ?
