From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rrsync: change perl script to python script
Date: Mon, 11 Jul 2022 22:53:31 +0000
Message-ID: <181139.rc918410302@nixpkgs.nixlore.dev>
In-Reply-To: <181139.patch.c19c7d96c52c@nixpkgs.nixlore.dev>
References: <181139@nixpkgs.nixlore.dev> <181139.patch.c19c7d96c52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181139#discussion_r918410302
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
> @@ -1,11 +1,13 @@
> -{ lib, stdenv, fetchurl, perl, rsync, fetchpatch }:
> +{ lib, stdenv, fetchurl, python3, rsync, fetchpatch }:

If you feel like it, you can clean these up. I think `lib`, `fetchurl` and `fetchpatch` are unused.
