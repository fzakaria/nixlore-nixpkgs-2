From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldmud: init at 3.6.6
Date: Sat, 10 Sep 2022 18:18:37 +0000
Message-ID: <190682.rc967686394@nixpkgs.nixlore.dev>
In-Reply-To: <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
References: <190682@nixpkgs.nixlore.dev> <190682.patch.0650000314d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190682#discussion_r967686394
X-GitHub-Login: SuperSandro2000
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
> +, python39, pythonSupportVersion ? python39 }:

```suggestion
, python39 }:
```
We can't use python 3.10?
