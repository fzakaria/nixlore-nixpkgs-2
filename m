From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 04 Sep 2020 04:07:02 +0000
Message-ID: <97028.rc483373778@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc483201297@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc483201297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r483373778
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake, writeText, boost, libpng, libjpeg, zlib
> +, openssl, libwebp, catch }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arc_unpacker";
> +  version = "b9843a13e2b67a618020fc12918aa8d7697ddfd5";

Fixed
