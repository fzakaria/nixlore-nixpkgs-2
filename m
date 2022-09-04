From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itk4, vtk_7: remove
Date: Sun, 04 Sep 2022 17:21:22 +0000
Message-ID: <189329.rc962345073@nixpkgs.nixlore.dev>
In-Reply-To: <189329.patch.1d28e5aa4761@nixpkgs.nixlore.dev>
References: <189329@nixpkgs.nixlore.dev> <189329.patch.1d28e5aa4761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189329#discussion_r962345073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18798,15 +18798,16 @@ with pkgs;
> [...]
> -  itk4 = callPackage ../development/libraries/itk/4.x.nix {
> -    stdenv = if stdenv.cc.isGNU && stdenv.system == "x86_64-linux" then gcc10Stdenv else stdenv;
> +  itk_5 = callPackage ../development/libraries/itk/5.x.nix {
>      inherit (darwin.apple_sdk.frameworks) Cocoa;
>    };
>  
> -  itk = callPackage ../development/libraries/itk {
> +  itk_5_3-unstable = callPackage ../development/libraries/itk/5.3-unstable.nix {

```suggestion
  itk-unstable = callPackage ../development/libraries/itk/unstable.nix {
```
