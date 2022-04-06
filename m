From: "serge-belov" <serge-belov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KACST TrueType Arabic fonts
Date: Wed, 06 Apr 2022 00:06:55 +0000
Message-ID: <166166.rc843358597@nixpkgs.nixlore.dev>
In-Reply-To: <166166.rc842248228@nixpkgs.nixlore.dev>
References: <166166@nixpkgs.nixlore.dev> <166166.rc842248228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166166#discussion_r843358597
X-GitHub-Login: serge-belov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/kacst/default.nix b/pkgs/data/fonts/kacst/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation {
> +  pname = "kacst";
> +  version = "2.01";
> +
> +  src = fetchurl {
> +    url = "mirror://debian/pool/main/f/fonts-kacst/fonts-kacst_2.01+mry.orig.tar.bz2";

I'll investigate the failed check
