From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {libbsd,libmd}: update
Date: Fri, 04 Aug 2023 10:37:02 +0000
Message-ID: <247082.rc1284264243@nixpkgs.nixlore.dev>
In-Reply-To: <247082.patch.898a23d41482@nixpkgs.nixlore.dev>
References: <247082@nixpkgs.nixlore.dev> <247082.patch.898a23d41482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247082#discussion_r1284264243
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmd/default.nix b/pkgs/development/libraries/libmd/default.nix
> @@ -1,35 +1,30 @@
>  { lib, stdenv, fetchurl, fetchpatch, autoreconfHook }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

:heart:
