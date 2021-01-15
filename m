From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openldap: fix build if openssl or cyrus_sasl are overridden to null, add flag for cyrus_sasl, require openssl
Date: Fri, 15 Jan 2021 11:09:37 +0000
Message-ID: <108046.rc558237585@nixpkgs.nixlore.dev>
In-Reply-To: <108046.rc558187318@nixpkgs.nixlore.dev>
References: <108046@nixpkgs.nixlore.dev> <108046.rc558187318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108046#discussion_r558237585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -1,4 +1,7 @@
> -{ stdenv, fetchurl, openssl, cyrus_sasl, db, groff, libtool }:
> +{ stdenv, lib, fetchurl, openssl, db, groff, libtool
> +, cyrus_sasl
> +, withCyrusSasl ? true

No, I am just joking and thinking that my review comments are not to be taken serious. sarcasm off.
