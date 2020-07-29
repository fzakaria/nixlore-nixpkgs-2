From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhdhomerun: git -> 20200521
Date: Wed, 29 Jul 2020 21:37:07 +0000
Message-ID: <93671.rc462604376@nixpkgs.nixlore.dev>
In-Reply-To: <93671.rc462160298@nixpkgs.nixlore.dev>
References: <93671@nixpkgs.nixlore.dev> <93671.rc462160298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93671#discussion_r462604376
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
> @@ -1,12 +1,12 @@
> -{ stdenv, fetchgit }:
> +{ stdenv, fetchurl }:
>  
> -stdenv.mkDerivation {
> -  name = "libhdhomerun-1efbcb";
> +stdenv.mkDerivation rec {
> +  pname = "libhdhomerun";
> +  version = "20200521";

If you look at https://www.silicondust.com/support/downloads/ and the ubuntu and arch repos they're all referring to the release as YYYYMMDD. To comply with upstream I think we should keep it that way.
