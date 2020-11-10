From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Tue, 10 Nov 2020 14:46:09 +0000
Message-ID: <103061.rc520617690@nixpkgs.nixlore.dev>
In-Reply-To: <103061.patch.6586a9cdbe2d@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev> <103061.patch.6586a9cdbe2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#discussion_r520617690
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -221,26 +221,34 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
>      #   , overrides : Defaulted (HaskellPackageOverrideSet)
>      #   , modifier : Defaulted
>      #   , returnShellEnv : Defaulted
> +    #   , hoogle : Defaulted

```suggestion
    #   , withHoogle : Defaulted
```
