From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc98: init at 9.8.1
Date: Tue, 10 Oct 2023 05:09:42 +0000
Message-ID: <260138.rc1351489757@nixpkgs.nixlore.dev>
In-Reply-To: <260138.patch.4d4312512686@nixpkgs.nixlore.dev>
References: <260138@nixpkgs.nixlore.dev> <260138.patch.4d4312512686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260138#discussion_r1351489757
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -397,6 +401,25 @@ in {
>        llvmPackages = pkgs.llvmPackages_15;
>      };
>      ghc96 = compiler.ghc963;
> +    ghc981 = callPackage ../development/compilers/ghc/9.8.1.nix {
> +      bootPkgs =
> +        # For GHC 9.2 no armv7l bindists are available.

I copied this from the definition for GHC 9.6 above, not sure if it needs to change.
