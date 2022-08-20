From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 2022-01-07 -> 2022-25-07, add README
Date: Sat, 20 Aug 2022 19:03:25 +0000
Message-ID: <182840.rc950729912@nixpkgs.nixlore.dev>
In-Reply-To: <182840.rc929052625@nixpkgs.nixlore.dev>
References: <182840@nixpkgs.nixlore.dev> <182840.rc929052625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182840#discussion_r950729912
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13873,7 +13873,13 @@ with pkgs;
>      stdenv = gcc7Stdenv;
>    }));
>  
> -  llvmPackages_latest = llvmPackages_13;
> +  llvmPackages_latest = recurseIntoAttrs (callPackage ../development/compilers/llvm/git ({

Backed out of this for now.
