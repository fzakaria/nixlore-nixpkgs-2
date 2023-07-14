From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.7.0 -> 3.7.1 and add package tests
Date: Fri, 14 Jul 2023 11:40:15 +0000
Message-ID: <243422.rc1263636344@nixpkgs.nixlore.dev>
In-Reply-To: <243422.rc1263564137@nixpkgs.nixlore.dev>
References: <243422@nixpkgs.nixlore.dev> <243422.rc1263564137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243422#discussion_r1263636344
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -61,15 +63,15 @@
>  , zstd
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

Good point @SuperSandro2000 . Should be fixed now. Thank you.
