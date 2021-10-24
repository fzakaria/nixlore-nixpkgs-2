From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build2: 0.13.0 -> 0.14.0
Date: Sun, 24 Oct 2021 20:04:39 +0000
Message-ID: <142627.rc735163955@nixpkgs.nixlore.dev>
In-Reply-To: <142627.rc735135012@nixpkgs.nixlore.dev>
References: <142627@nixpkgs.nixlore.dev> <142627.rc735135012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142627#discussion_r735163955
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/build2/default.nix b/pkgs/development/tools/build-managers/build2/default.nix
> @@ -17,27 +17,22 @@ let
> [...]
>  
>    patches = [
>      # Remove any build/host config entries which refer to nix store paths
>      ./remove-config-store-paths.patch
>      # Pick up sysdirs from NIX_LDFLAGS
>      ./nix-ldflags-sysdirs.patch
> -    # Fix stray '-l' linker flags in pkg-config files (remove in next release)
> -    (fetchpatch {

Done
