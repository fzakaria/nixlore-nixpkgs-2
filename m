From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taler-exchange, taler-merchant: init at 0.8.1, 0.8.0
Date: Sun, 07 Mar 2021 01:05:42 +0000
Message-ID: <115292.rc588953742@nixpkgs.nixlore.dev>
In-Reply-To: <115292.patch.28ed56cda2d3@nixpkgs.nixlore.dev>
References: <115292@nixpkgs.nixlore.dev> <115292.patch.28ed56cda2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115292#discussion_r588953742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/gnunet/default.nix b/pkgs/applications/networking/p2p/gnunet/default.nix
> @@ -1,7 +1,9 @@
>  { lib, stdenv, fetchurl, adns, curl, gettext, gmp, gnutls, libextractor
>  , libgcrypt, libgnurl, libidn, libmicrohttpd, libtool, libunistring
>  , makeWrapper, ncurses, pkg-config, libxml2, sqlite, zlib
> -, libpulseaudio, libopus, libogg, jansson, libsodium }:
> +, libpulseaudio, libopus, libogg, jansson, libsodium
> +
> +, postgresqlSupport ? false, postgresql }:

```suggestion
, libpulseaudio, libopus, libogg, jansson, libsodium
, postgresqlSupport ? false, postgresql }:
```
