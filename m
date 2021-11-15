From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xstow: init on 1.0.2
Date: Mon, 15 Nov 2021 12:06:20 +0000
Message-ID: <141416.rc749265271@nixpkgs.nixlore.dev>
In-Reply-To: <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
References: <141416@nixpkgs.nixlore.dev> <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141416#discussion_r749265271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, fetchurl, ncurses }:
> +stdenv.mkDerivation rec {
> +  pname = "xstow";
> +  version = "1.0.2";
> +
> +  src = fetchurl {
> +    url = "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.bz2";

This should use https and mirror://
