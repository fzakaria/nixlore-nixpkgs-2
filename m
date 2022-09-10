From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 19:34:47 +0000
Message-ID: <190682.rc967694575@nixpkgs.nixlore.dev>
In-Reply-To: <190682.rc967686806@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.rc967686806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967694575
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ldmud/default.nix b/pkgs/games/ldmud/default.nix
> @@ -0,0 +1,107 @@
> +{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config, bison, libiconv
> +, pcreSupport ? true, pcre, gcryptSupport ? true, libgcrypt, erqSupport ? "erq"
> +, compatModeSupport ? false, filenameSpacesSupport ? false, ipv6Support ? false
> +, mccpSupport ? false, zlib, mysqlSupport ? false, libmysqlclient
> +, postgresSupport ? false, postgresql, sqliteSupport ? false, sqlite
> +, jsonSupport ? false, json_c, xmlSupport ? false, libxml2
> +, deprecatedSupport ? true, tlsSupport ? false, openssl, pythonSupport ? false

I've trimmed it down to just:
* MCCP support
* Mysql support
* Postgres support
* Sqlite support
* TLS support
* Python support
* IPv6 support

I dropped the configurable erq mode, the deprecated efuns option, the fielname spaces option, gcrypt option, pcre option, and compat mode option.
