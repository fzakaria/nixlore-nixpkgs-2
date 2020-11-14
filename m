From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Sat, 14 Nov 2020 06:39:22 +0000
Message-ID: <97028.rc523385101@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc523168355@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc523168355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523385101
X-GitHub-Login: midchildan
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

The most direct reason for choosing the current `HEAD` was that latest release wouldn't build, though the fact that the latest release seems far behind `HEAD` did influence my choice.
