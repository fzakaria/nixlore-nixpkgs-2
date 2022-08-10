From: "spencerpogo" <spencerpogo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.nfd: init at scm-1
Date: Wed, 10 Aug 2022 16:09:32 +0000
Message-ID: <185715.rc942646833@nixpkgs.nixlore.dev>
In-Reply-To: <185715.rc942118305@nixpkgs.nixlore.dev>
References: <185715@nixpkgs.nixlore.dev> <185715.rc942118305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185715#discussion_r942646833
X-GitHub-Login: spencerpogo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -3,134 +3,141 @@
> [...]
> -, lib
> -}@args:
> +{ fetchurl, stdenv, lua, unzip, pkg-config, pcre, oniguruma, gnulib, tre, glibc
> +, sqlite, openssl, expat, autoreconfHook, gnum4, postgresql, cyrus_sasl
> +, fetchFromGitHub, which, writeText, pkgs, lib }@args:
>  
>  let
> -  packages = ( self:

My bad, ran `nixfmt` on it and didn't check the diff
