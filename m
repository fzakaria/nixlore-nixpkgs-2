From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 19:42:06 +0000
Message-ID: <109551.rc559021019@nixpkgs.nixlore.dev>
In-Reply-To: <109551.rc558982668@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.rc558982668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r559021019
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -1,8 +1,9 @@
> -{ stdenv, lib, fetchurl, perl, pkgconfig, systemd, openssl
> +{ stdenv, lib, fetchurl, fetchpatch, perl, pkgconfig, systemd, openssl
>  , bzip2, zlib, lz4, inotify-tools, pam, libcap
>  , clucene_core_2, icu, openldap, libsodium, libstemmer, cyrus_sasl
>  , nixosTests
>  # Auth modules
> +, withLua ? true, lua, autoreconfHook

Yes, dovecot is my imap server.  But I see that you have commit access so I assume you're going to merge this anyway.
