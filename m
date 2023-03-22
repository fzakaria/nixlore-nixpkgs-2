From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgourou: init at 0.8.1
Date: Wed, 22 Mar 2023 14:27:37 +0000
Message-ID: <222537.rc1144904159@nixpkgs.nixlore.dev>
In-Reply-To: <222537.rc1144861898@nixpkgs.nixlore.dev>
References: <222537@nixpkgs.nixlore.dev> <222537.rc1144861898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222537#discussion_r1144904159
X-GitHub-Login: dadada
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

Try `extension = "zip"`. Also, the download resulted in a different hash for me. I have `sha256-X56K4z1+k62Q9pxnN8kx35oc7+uJJN/o/tpnKx1FjwE=`
