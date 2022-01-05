From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm12: create fix-llvm-issue-49955.patch
Date: Wed, 05 Jan 2022 07:49:28 +0000
Message-ID: <152321.rc778606917@nixpkgs.nixlore.dev>
In-Reply-To: <152321.patch.afca44c06419@nixpkgs.nixlore.dev>
References: <152321@nixpkgs.nixlore.dev> <152321.patch.afca44c06419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152321#discussion_r778606917
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/12/llvm/default.nix b/pkgs/development/compilers/llvm/12/llvm/default.nix
> @@ -58,6 +58,9 @@ in stdenv.mkDerivation (rec {
>      ++ [ zlib ];
>  
>    patches = [
> +    # Fix llvm being miscompiled by some gccs. See llvm/llvm-project#49955

Rather avoid the github shorthand I cannot click on
```suggestion
    # Fix llvm being miscompiled by some gccs. See https://github.com/llvm/llvm-project/issues/49955
```
