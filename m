From: "sevenautumns" <sevenautumns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 14:12:43 +0000
Message-ID: <222537.rc1144880927@nixpkgs.nixlore.dev>
In-Reply-To: <222537.rc1144861898@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.rc1144861898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1144880927
X-GitHub-Login: sevenautumns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgourou/default.nix b/pkgs/development/libraries/libgourou/default.nix
> @@ -0,0 +1,48 @@
> +{ lib, stdenv, fetchurl, pugixml, updfparser, curl, openssl, libzip, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libgourou";
> +  version = "0.8.1";
> +
> +  src = fetchurl {

`fetchgit` also does not work, because apparently soutade.fr requires ssh for cloning
