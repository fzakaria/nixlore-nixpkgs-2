From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jcef: 611 -> 654
Date: Sat, 29 Apr 2023 23:55:40 +0000
Message-ID: <224453.rc1181142477@nixpkgs.nixlore.dev>
In-Reply-To: <224453.patch.e2a11e4e29f5@nixpkgs.nixlore.dev>
References: <224453@nixpkgs.nixlore.dev> <224453.patch.e2a11e4e29f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224453#discussion_r1181142477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -76,8 +76,8 @@ buildType = if debugBuild then "Debug" else "Release";
>  
>  in stdenv.mkDerivation rec {
>    name = "jcef-jetbrains";
> -  rev = "153d40c761a25a745d7ebf0ee3a024bbc2c840b5";
> -  commit-num = "611";  # Run `git rev-list --count HEAD`
> +  rev = "3dfde2a70f1f914c6a84ba967123a0e38f51053f";
> +  commit-num = "654";  # Run `git rev-list --count HEAD`

```suggestion
  version = "654";  # Run `git rev-list --count HEAD`
```
How about we use the commit number as the version? Before the package did not have one at all. This also solves the question how to write the commit message
