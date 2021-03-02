From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.1.0 -> 4.2.0
Date: Tue, 02 Mar 2021 00:54:18 +0000
Message-ID: <114196.rc585165083@nixpkgs.nixlore.dev>
In-Reply-To: <114196.patch.2effff38c601@nixpkgs.nixlore.dev>
References: <114196@nixpkgs.nixlore.dev> <114196.patch.2effff38c601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114196#discussion_r585165083
X-GitHub-Login: mweinelt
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

Please undo this change. Having the inputs one on each line is better for diff and merges.
