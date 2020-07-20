From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontpreview: init at 1.0.6
Date: Mon, 20 Jul 2020 14:54:10 +0000
Message-ID: <93535.rc457462213@nixpkgs.nixlore.dev>
In-Reply-To: <93535.rc457453188@nixpkgs.nixlore.dev>
References: <93535@nixpkgs.nixlore.dev> <93535.rc457453188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93535#discussion_r457462213
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fontpreview/default.nix b/pkgs/applications/misc/fontpreview/default.nix
> @@ -0,0 +1,40 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, xdotool, fzf, imagemagick, sxiv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fontpreview";
> +  version = "1.0.6";

Yep, I also noticed that. To me that means the author didn't intend to release the new version yet, but only wanted to prepare the new release.
