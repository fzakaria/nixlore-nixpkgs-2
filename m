From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross improvements
Date: Thu, 21 Oct 2021 19:53:15 +0000
Message-ID: <142415.rc734000808@nixpkgs.nixlore.dev>
In-Reply-To: <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
References: <142415@nixpkgs.nixlore.dev> <142415.patch.e937fd52690d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142415#discussion_r734000808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/m17n-lib/otf.nix b/pkgs/tools/inputmethods/m17n-lib/otf.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, libXaw, freetype }:
> +{ lib, stdenv, fetchurl, fetchpatch, pkg-config, autoreconfHook, libXaw, freetype }:
>  
>  stdenv.mkDerivation rec {
>    name = "libotf-0.9.16";

Can we switch that to pname+version?
