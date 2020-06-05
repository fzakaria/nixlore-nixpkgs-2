From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: Add support for mod_opusfile
Date: Fri, 05 Jun 2020 19:36:44 +0000
Message-ID: <89556.rc436124927@nixpkgs.nixlore.dev>
In-Reply-To: <89556.patch.86d311660ab7@nixpkgs.nixlore.dev>
References: <89556@nixpkgs.nixlore.dev> <89556.patch.86d311660ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89556#discussion_r436124927
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/freeswitch/default.nix b/pkgs/servers/sip/freeswitch/default.nix
> @@ -1,9 +1,9 @@
>  { fetchFromGitHub, stdenv, lib, pkgconfig, autoreconfHook
>  , ncurses, gnutls, readline
>  , openssl, perl, sqlite, libjpeg, speex, pcre
> -, ldns, libedit, yasm, which, libsndfile, libtiff
> +, ldns, libedit, yasm, which, libsndfile, libtiff, libopus

`libopus` is not used in this file anymore.
