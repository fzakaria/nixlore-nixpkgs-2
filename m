From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 19:18:43 +0000
Message-ID: <97028.rc523172418@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc523168355@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc523168355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523172418
X-GitHub-Login: vikanezrimaya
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

The tool doesn't seem like it's being actively maintained. When reviewing, I assumed that a critical bugfix that's needed in the workflow of the PR author is present somewhere between latest release and HEAD of the main branch (the rev described in the PR points to the current HEAD at the time of writing this), and the commit is more than a year old.
