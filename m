From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Tue, 10 Nov 2020 14:47:28 +0000
Message-ID: <103061.rc520618840@nixpkgs.nixlore.dev>
In-Reply-To: <103061.patch.6586a9cdbe2d@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.patch.6586a9cdbe2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r520618840
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -221,26 +221,34 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
> [...]
>      # Given a path to a haskell package directory, an optional package name
>      # which defaults to the base name of the path, an optional set of source
>      # overrides as appropriate for the 'packageSourceOverrides' function, an
>      # optional set of arbitrary overrides, and an optional haskell package
>      # modifier, return a derivation appropriate for nix-build or nix-shell to
> -    # build that package.
> +    # build that package. By default a hoogle database is generated if a shell
> +    # environment is requested.

There doesn't actually appear to be an explanation here of what `returnShellEnv` does.  Could you add this as well?
