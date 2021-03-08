From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Mon, 08 Mar 2021 20:19:36 +0000
Message-ID: <115121.rc589720640@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc588925069@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc588925069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r589720640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/xjadeo/default.nix b/pkgs/tools/video/xjadeo/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, autoreconfHook, fetchFromGitHub, ffmpeg, freetype, libGLU
> +, libjack2, liblo, libX11, libXv, pkg-config, portmidi, xorg }:
> +stdenv.mkDerivation rec {

If you take a look at other new packages you will see that this is standard formatting. Look at any good example at https://nixos.org/manual/nixpkgs/unstable/#how-to-develop and you will see that it is standard.

P.S.: It does not really matter what nixfmt says and if it minds the gap or not.
