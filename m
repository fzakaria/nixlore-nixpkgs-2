From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Tue, 02 Mar 2021 12:56:14 +0000
Message-ID: <114769.rc585540902@nixpkgs.nixlore.dev>
In-Reply-To: <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev> <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#discussion_r585540902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -1,29 +1,32 @@
> [...]
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, db5
> +, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qttools ? null, qmake ? null, qrencode, withGui
> +, hexdump, Cocoa ? null }:
>  
>  with lib;

That could be removed to make it clear where lib is used.
