From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added gazou package
Date: Sat, 19 Aug 2023 22:27:56 +0000
Message-ID: <250029.rc1299274653@nixpkgs.nixlore.dev>
In-Reply-To: <250029.patch.182c112b9b63@nixpkgs.nixlore.dev>
References: <250029@nixpkgs.nixlore.dev> <250029.patch.182c112b9b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250029#discussion_r1299274653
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

As there are releases available, please add a comment explaining why you use a snapshot.
