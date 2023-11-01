From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passim: init unstable-2023-07-31
Date: Wed, 01 Nov 2023 12:49:06 +0000
Message-ID: <247616.rc1378757417@nixpkgs.nixlore.dev>
In-Reply-To: <247616.patch.b19939438688@nixpkgs.nixlore.dev>
References: <247616@nixpkgs.nixlore.dev> <247616.patch.b19939438688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247616#discussion_r1378757417
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/passim/default.nix b/pkgs/servers/passim/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, meson, ninja, pkg-config, glib
> +, gobject-introspection, python3, systemd }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "passim";
> +  version = "unstable-2023-07-31";

Version 0.1.4 was released recently: https://github.com/hughsie/passim/releases/tag/0.1.4
