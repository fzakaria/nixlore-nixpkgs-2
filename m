From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build2: 0.13.0 -> 0.14.0
Date: Sun, 24 Oct 2021 15:32:54 +0000
Message-ID: <142627.rc735135012@nixpkgs.nixlore.dev>
In-Reply-To: <142627.patch.1c6b48a42348@nixpkgs.nixlore.dev>
References: <142627@nixpkgs.nixlore.dev> <142627.patch.1c6b48a42348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142627#discussion_r735135012
X-GitHub-Login: SuperSandro2000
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

Please remove the unused fetchpatch from inputs.
