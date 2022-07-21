From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_taler-exchange:_0.8.1_->_unstable-2022-07-17_an?= =?utf-8?q?d_taler-merchant:_0.8.=E2=80=A6?=
Date: Thu, 21 Jul 2022 20:09:30 +0000
Message-ID: <182139.rc927062086@nixpkgs.nixlore.dev>
In-Reply-To: <182139.patch.a79ea27f16b7@nixpkgs.nixlore.dev>
References: <182139@nixpkgs.nixlore.dev> <182139.patch.a79ea27f16b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182139#discussion_r927062086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,58 +1,124 @@
> [...]
> -, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite }:
> +{ lib, stdenv, fetchgit, curl, gnunet, jansson, libgcrypt, libmicrohttpd_0_9_72
> +, qrencode, libsodium, libtool, libunistring, pkg-config, postgresql
> +, autoreconfHook, python39, recutils, wget, jq, gettext, texinfo
> +}:
>  
>  let
>    gnunet' = gnunet.override { postgresqlSupport = true; };

I think we should move this into top-level.
