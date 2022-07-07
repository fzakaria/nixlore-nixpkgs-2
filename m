From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Thu, 07 Jul 2022 20:05:20 +0000
Message-ID: <177538.rc916239997@nixpkgs.nixlore.dev>
In-Reply-To: <177538.patch.10362d728084@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev> <177538.patch.10362d728084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#discussion_r916239997
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
> @@ -1,26 +1,28 @@
> -{ lib, stdenv, fetchurl, libxml2, libxslt }:
> +{ lib, stdenv, libxml2, libxslt, pkg-config, cmake, fetchFromGitHub, perl, bison, flex, fetchpatch }:
>  
>  stdenv.mkDerivation rec {
>    pname = "raptor2";
> -  version = "2.0.15";
> +  version = "unstable-2022-06-06";

Great that you managed to fix this too!
