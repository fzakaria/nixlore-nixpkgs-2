From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] sqlite: add patch for CVE-2022-46908
Date: Fri, 16 Dec 2022 22:13:50 +0000
Message-ID: <205966.rc1051202634@nixpkgs.nixlore.dev>
In-Reply-To: <205966.patch.a7a2489afd1a@nixpkgs.nixlore.dev>
References: <205966@nixpkgs.nixlore.dev> <205966.patch.a7a2489afd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205966#discussion_r1051202634
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, zlib, readline, ncurses
> +{ lib, stdenv, fetchurl, zlib, readline, ncurses, fetchpatch

Leftover `fetchpatch`? The change does not introduce new calls.
