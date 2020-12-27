From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.3 -> 0.10.1
Date: Sun, 27 Dec 2020 16:01:13 +0000
Message-ID: <107643.rc549129570@nixpkgs.nixlore.dev>
In-Reply-To: <107643.rc549119304@nixpkgs.nixlore.dev>
References: <107643@nixpkgs.nixlore.dev> <107643.rc549119304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107643#discussion_r549129570
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmesode/default.nix b/pkgs/development/libraries/libmesode/default.nix
> @@ -1,32 +1,33 @@
> -{ stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, libtool, openssl, expat, pkgconfig, check }:
> +{ stdenv
> +, fetchFromGitHub
> +, fetchpatch

Marked as broken and also removed `fetchpatch`, thanks for picking up on that :)
