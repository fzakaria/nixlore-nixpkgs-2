From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.shellFor: improve documentation
Date: Tue, 03 Nov 2020 23:56:16 +0000
Message-ID: <102598.rc517023430@nixpkgs.nixlore.dev>
In-Reply-To: <102598.patch.564311c701c7@nixpkgs.nixlore.dev>
References: <102598@nixpkgs.nixlore.dev> <102598.patch.564311c701c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102598#discussion_r517023430
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -285,38 +286,143 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
> -          in self.mkDerivation genericBuilderArgs;
> +        # A list of the packages we want to build a development shell for.
> +        #
> +        # This is a list of Haskell package derivations.
> +        selected = packages self;
> +
> +        # This is a list of attribute sets, where the each attribute set
> +        # corresponds to the build inputs one of the packages input to shellFor.

```suggestion
        # corresponds to the build inputs of one of the packages input to shellFor.
```
