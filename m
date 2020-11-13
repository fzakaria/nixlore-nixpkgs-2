From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 20:18:07 +0000
Message-ID: <97028.rc523200932@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc523168355@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc523168355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523200932
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libjpeg, zlib
> +, openssl, libwebp, catch }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arc_unpacker";
> +  version = "unstable-2019-01-28";

You're most likely right. Still: If that critical bugfix exists that knowledge should be made explicit. Even if upstream seems unmaintained, it can't hurt to give them notice. Maybe they just consider the current version "good enough" and an issue will prompt them to make that status "official" with a new release. If they ignore it, little is lost.
