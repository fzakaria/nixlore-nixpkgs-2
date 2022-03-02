From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdrmerge: init at unstable-2020-11-12
Date: Wed, 02 Mar 2022 03:16:18 +0000
Message-ID: <157087.rc817314469@nixpkgs.nixlore.dev>
In-Reply-To: <157087.rc816763460@nixpkgs.nixlore.dev>
References: <157087@nixpkgs.nixlore.dev> <157087.rc816763460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157087#discussion_r817314469
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alglib/default.nix b/pkgs/development/libraries/alglib/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchurl, cmake, clang }:
> +
> +stdenv.mkDerivation rec {

Without `rec` I get the error `error: undefined variable 'version' at /home/micas/Desktop/nixpkgs/pkgs/development/libraries/alglib/default.nix:8:57`
