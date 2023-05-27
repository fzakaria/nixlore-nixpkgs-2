From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Sat, 27 May 2023 10:16:54 +0000
Message-ID: <233112.rc1207853795@nixpkgs.nixlore.dev>
In-Reply-To: <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev> <233112.patch.40d608b3eb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#discussion_r1207853795
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -181,4 +181,7 @@ self: super: {
> 
>    # Needs OneTuple for ghc < 9.2
>    binary-orphans = addBuildDepends [ self.OneTuple ] super.binary-orphans;
> +
> +  # 2023-05-212: doesn't support Cabal >= 3.8 but GHC 9 works since it ships cabal 3.6

Typo in date.
