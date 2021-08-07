From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 07 Aug 2021 10:12:20 +0000
Message-ID: <119719.rc684614469@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc682612445@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc682612445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r684614469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitHub, pkg-config, python3Packages, autoreconfHook
> +, libuuid, sqlite, glib, libevent, libsearpc, openssl, fuse, libarchive, which
> +, vala, cmake, oniguruma }:
> +
> +let
> +  libevhtp = import ./libevhtp.nix {
> +    inherit stdenv lib fetchFromGitHub cmake libevent;
> +  };

A comment with that would be nice.
