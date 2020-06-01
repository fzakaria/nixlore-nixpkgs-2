From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Mon, 01 Jun 2020 20:53:07 +0000
Message-ID: <89171.rc433483533@nixpkgs.nixlore.dev>
In-Reply-To: <89171.rc432971444@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.rc432971444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r433483533
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -0,0 +1,75 @@
> +{ stdenv, fetchgit, pkgconfig, libjack2, liblo, libGL, libX11, lv2, fftw }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "uhhyou.lv2";

This review wasn't addressed as well.
