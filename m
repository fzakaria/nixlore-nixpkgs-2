From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Tue, 16 Mar 2021 13:44:32 +0000
Message-ID: <114196.rc595181782@nixpkgs.nixlore.dev>
In-Reply-To: <114196.rc585165083@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev> <114196.rc585165083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#discussion_r595181782
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -1,21 +1,12 @@
> [...]
> -, pkg-config
> -, cmake
> -
> -, zlib
> -, libjpeg
> -, xz
> -}:
> +{ lib, stdenv, fetchurl, cmake, pkg-config, libdeflate, libjpeg, xz, zlib }:

> and has no meaningful impact on merges since conflicts are rare and are not likely caused just by the changed args.

Often merging the master and staging branches I have a different experience here. Its very annoying having to check the lists of arguments when there are many arguments. Here there aren't many, but solving merge conflicts when you have a whole block of arguments is not fun.
