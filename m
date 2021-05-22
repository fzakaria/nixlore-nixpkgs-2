From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-haskell.nix: test static linking as well
Date: Sat, 22 May 2021 13:34:34 +0000
Message-ID: <124025.rc637404813@nixpkgs.nixlore.dev>
In-Reply-To: <124025.patch.0fddf5bd5a3e@nixpkgs.nixlore.dev>
References: <124025@nixpkgs.nixlore.dev> <124025.patch.0fddf5bd5a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124025#discussion_r637404813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -81,6 +81,9 @@ let
>  
>    recursiveUpdateMany = builtins.foldl' lib.recursiveUpdate {};
>  
> +  staticHaskellPackagesPlatforms =
> +    packagePlatforms pkgs.pkgsStatic.haskellPackages;

```suggestion
  staticHaskellPackagesPlatforms = packagePlatforms pkgs.pkgsStatic.haskellPackages;
```
