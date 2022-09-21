From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Wed, 21 Sep 2022 17:06:33 +0000
Message-ID: <190682.rc976788805@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r976788805
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,79 @@
> +{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config, bison, libiconv
> +, pcre, libgcrypt, ipv6Support ? false, mccpSupport ? false, zlib
> +, mysqlSupport ? false, libmysqlclient, postgresSupport ? false, postgresql
> +, sqliteSupport ? false, sqlite, json_c, libxml2, tlsSupport ? false, openssl
> +, pythonSupport ? false, python310 }:

Separate the `*Support` args? See [an example](https://github.com/ckiee/nixpkgs/blob/8709490e60f42c4fcd402eb96cdfaa93f86669ae/pkgs/development/libraries/ffmpeg/generic.nix#L1-L26).
