From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.5.2 -> 1.8.3
Date: Fri, 19 Feb 2021 09:33:25 +0000
Message-ID: <111006.rc579047746@nixpkgs.nixlore.dev>
In-Reply-To: <111006.rc577654651@nixpkgs.nixlore.dev>
References: <111006@nixpkgs.nixlore.dev> <111006.rc577654651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111006#discussion_r579047746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -1,27 +1,69 @@
> -{ stdenv, lib, fetchFromGitHub, autoreconfHook, makeWrapper, pkg-config
> -, zlib, lzma, bzip2, mtools, dosfstools, zip, unzip, libconfuse, libsodium
> -, libarchive, darwin, coreutils }:
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, autoreconfHook
> +, darwin

Removed, thanks.
