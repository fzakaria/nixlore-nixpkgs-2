From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic support for the ESP32
Date: Sat, 12 Sep 2020 08:58:48 +0000
Message-ID: <96131.rc487387794@nixpkgs.nixlore.dev>
In-Reply-To: <96131.rc475755953@nixpkgs.nixlore.dev>
References: <96131@nixpkgs.nixlore.dev> <96131.rc475755953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96131#discussion_r487387794
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/8/default.nix b/pkgs/development/compilers/gcc/8/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, targetPackages, fetchurl, fetchpatch, noSysDirs
> +{ stdenv, targetPackages, fetchurl, fetchFromGitHub, fetchpatch, noSysDirs

Possibly here:
https://github.com/NixOS/nixpkgs/blob/04cea8b44a65a9cbb515b5d1996ccbe80088a84a/pkgs/stdenv/cross/default.nix#L56-L68
