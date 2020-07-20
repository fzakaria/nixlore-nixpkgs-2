From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontpreview: init at 1.0.6
Date: Mon, 20 Jul 2020 14:44:41 +0000
Message-ID: <93535.rc457453188@nixpkgs.nixlore.dev>
In-Reply-To: <93535.patch.2811cf8bd85f@nixpkgs.nixlore.dev>
References: <93535@nixpkgs.nixlore.dev> <93535.patch.2811cf8bd85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93535#discussion_r457453188
X-GitHub-Login: davidak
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

1.0.7 exists as commit, but no tag :(

https://github.com/sdushantha/fontpreview/commit/e18f6d39b35aa5658dba324cab9d8209b5036664
