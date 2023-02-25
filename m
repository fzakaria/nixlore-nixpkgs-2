From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Sat, 25 Feb 2023 15:35:31 +0000
Message-ID: <217410.rc1117939694@nixpkgs.nixlore.dev>
In-Reply-To: <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev> <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#discussion_r1117939694
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -1,83 +1,53 @@
> [...]
>  }:
>  
> -let
> -  inherit (cudaPackages) cudatoolkit cudaFlags;
> -in stdenv.mkDerivation (finalAttrs: {
> -  pname = "magma";
> -  version = "2.6.2";
> +# Type aliases

Wow! Is there a language server that can read this?
