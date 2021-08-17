From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.0
Date: Tue, 17 Aug 2021 12:05:41 +0000
Message-ID: <128939.rc690305260@nixpkgs.nixlore.dev>
In-Reply-To: <128939.patch.666468be2e8c@nixpkgs.nixlore.dev>
References: <128939@nixpkgs.nixlore.dev> <128939.patch.666468be2e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128939#discussion_r690305260
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,30 +1,38 @@
> -{ stdenv, lib, fetchurl, pkg-config, m4, perl, libarchive, openssl, zlib, bzip2,
> -xz, curl, runtimeShell }:
> +{ fetchpatch, fetchurl, lib, meson, ninja, stdenv, pkg-config, python3,
> +  asciidoc, bzip2, curl, gpgme, libarchive, openssl, runtimeShell, xz, zlib }:

While you're at it, can you please break it down into multiple lines?
