From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Mon, 21 Aug 2023 09:38:23 +0000
Message-ID: <250029.rc1299869839@nixpkgs.nixlore.dev>
In-Reply-To: <250029.rc1299274653@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.rc1299274653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299869839
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/Gazou/default.nix b/pkgs/tools/text/Gazou/default.nix
> @@ -0,0 +1,29 @@
> +# gazou.nix
> +{ lib, stdenv, fetchFromGitHub, cmake, leptonica, pkgconfig, qtbase, qtx11extras, tesseract, wrapQtAppsHook }:
> +
> +stdenv.mkDerivation {
> +  pname = "gazou";
> +  version = "unstable-2023-05-14";

Personally I'd provide it close to the `version` rather than the `src`. As the `src` just follows the `version` usually.
