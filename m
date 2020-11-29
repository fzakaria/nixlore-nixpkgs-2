From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-review: Init at 2.3.3
Date: Sun, 29 Nov 2020 23:30:11 +0000
Message-ID: <105371.rc532285900@nixpkgs.nixlore.dev>
In-Reply-To: <105371.patch.200f41350fe3@nixpkgs.nixlore.dev>
References: <105371@nixpkgs.nixlore.dev> <105371.patch.200f41350fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105371#discussion_r532285900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
> @@ -5,8 +5,8 @@
>    }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
>  
>  let
> -  nodeEnv = import ../../../node-packages/node-env.nix {
> -    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
> +  nodeEnv = import ./node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

```suggestion
    inherit (pkgs) stdenv python2 util-linux runCommand writeTextFile;
```
