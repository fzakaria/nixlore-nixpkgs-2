From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jtdx: init at 159
Date: Mon, 12 Dec 2022 18:23:33 +0000
Message-ID: <188003.rc1046221497@nixpkgs.nixlore.dev>
In-Reply-To: <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
References: <188003@nixpkgs.nixlore.dev> <188003.patch.300da0e8684b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188003#discussion_r1046221497
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/jtdx/default.nix b/pkgs/applications/radio/jtdx/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, fetchFromGitHub, asciidoc, asciidoctor, autoconf, automake, cmake,
> +  docbook_xsl, fftw, fftwFloat, gfortran, libtool, libusb1, qtbase,
> +  qtmultimedia, qtserialport, qttools, boost, texinfo, wrapQtAppsHook, jtdxhamlib, libsForQt5 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "jtdx";
> +  version = "2.2.159";

Is this a tag? Can it be used as the rev in `fetchFromGitHub` (e.g. `rev = "v${version}";`)?
