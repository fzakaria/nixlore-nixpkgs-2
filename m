From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ebusd: new package & module
Date: Fri, 21 Jul 2023 07:36:42 +0000
Message-ID: <243517.rc1270327631@nixpkgs.nixlore.dev>
In-Reply-To: <243517.patch.c101fe6b4203@nixpkgs.nixlore.dev>
References: <243517@nixpkgs.nixlore.dev> <243517.patch.c101fe6b4203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243517#discussion_r1270327631
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ebusd/default.nix b/pkgs/servers/ebusd/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, pkgs, fetchFromGitHub, argparse, mosquitto, cmake, autoconf, automake, libtool, pkg-config, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ebusd";

so sorry I just noticed this before merging actually.
this should be pname not name
it should also include a version attribute.
so most likely
```
pname = "ebusd";
version = "23.2";
```
