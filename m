From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.shellFor: improve documentation
Date: Tue, 03 Nov 2020 23:54:38 +0000
Message-ID: <102598.rc517022956@nixpkgs.nixlore.dev>
In-Reply-To: <102598.patch.564311c701c7@nixpkgs.nixlore.dev>
References: <102598@nixpkgs.nixlore.dev> <102598.patch.564311c701c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102598#discussion_r517022956
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -285,38 +286,143 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
>      #     bash$ nix-shell --run "cabal new-build all"
>      #     bash$ nix-shell --run "python"
> -    shellFor = { packages, withHoogle ? false, ... } @ args:
> +    shellFor =
> +      { # Packages to create this development shell for.  These are usually
> +        # your local packages.
> +        packages
> +      , # Whether or not to generated a Hoogle database for all the

```suggestion
      , # Whether or not to generate a Hoogle database for all the
```
