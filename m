From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Wed, 13 Apr 2022 10:22:54 +0000
Message-ID: <140477.rc849324639@nixpkgs.nixlore.dev>
In-Reply-To: <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r849324639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,100 @@
>  { lib, stdenv, fetchurl, curl, gnunet, jansson, libgcrypt, libmicrohttpd
> -, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite }:
> +, qrencode, libsodium, libtool, pkg-config, postgresql, sqlite, autoreconfHook, jinja2, recutils, wget, jq, gettext, texinfo

packages outside of pythonPackages should use python or pythonPackages as an input instead of the individual package.
