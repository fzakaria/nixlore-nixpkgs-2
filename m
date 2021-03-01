From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.2 -> 1.14.3
Date: Mon, 01 Mar 2021 17:59:37 +0000
Message-ID: <114769.rc584931662@nixpkgs.nixlore.dev>
In-Reply-To: <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
References: <114769@nixpkgs.nixlore.dev> <114769.patch.2c4a9ef42712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114769#discussion_r584931662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/dogecoin.nix b/pkgs/applications/blockchains/dogecoin.nix
> @@ -1,25 +1,22 @@
> -{ lib, stdenv , fetchFromGitHub
> -, pkg-config, autoreconfHook
> -, db5, openssl, boost, zlib, miniupnpc, libevent
> -, protobuf, util-linux, qt4, qrencode
> -, withGui }:
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, db5
> +, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase ? null
> +, wrapQtAppsHook ? null, qrencode, withGui }:

```suggestion
, openssl, boost, zlib, miniupnpc, libevent, protobuf, qtbase
, wrapQtAppsHook, qrencode, withGui }:
```
