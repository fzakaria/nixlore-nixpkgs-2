From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netproc: init at unstable-2022-02-11
Date: Thu, 17 Mar 2022 01:49:16 +0000
Message-ID: <164366.rc828642111@nixpkgs.nixlore.dev>
In-Reply-To: <164366.rc828459287@nixpkgs.nixlore.dev>
References: <164366@nixpkgs.nixlore.dev> <164366.rc828459287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164366#discussion_r828642111
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netproc/default.nix b/pkgs/tools/networking/netproc/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "netproc";
> +  version = "unstable-2022-02-11";

The upstream mater branch makes a series of patches to fix build problem, especially ncursesw6, it's difficult to use fetchpatch to apply cleanly without hunk FAILED.
