From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: ghcWithPackages needs buildHaskellPackages scope
Date: Thu, 25 May 2023 12:36:56 +0000
Message-ID: <230149.rc1205454951@nixpkgs.nixlore.dev>
In-Reply-To: <230149.rc1186603908@nixpkgs.nixlore.dev>
References: <230149@nixpkgs.nixlore.dev> <230149.rc1186603908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230149#discussion_r1205454951
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -281,7 +281,7 @@ in package-set { inherit pkgs lib callPackage; } self // {
>      # GHC is setup with a package database with all the specified Haskell packages.
>      #
>      # ghcWithPackages :: (HaskellPkgSet -> [ HaskellPkg ]) -> Derivation
> -    ghcWithPackages = self.callPackage ./with-packages-wrapper.nix {

That makes sense, thanks for the explanation!
