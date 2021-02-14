From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: add man page documentation ports
Date: Sun, 14 Feb 2021 17:38:35 +0000
Message-ID: <113118.rc575840268@nixpkgs.nixlore.dev>
In-Reply-To: <113118.rc575839761@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev> <113118.rc575839761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118#discussion_r575840268
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/skaware/build-skaware-man-pages.nix b/pkgs/build-support/skaware/build-skaware-man-pages.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +{
> +  # : string

type hints like `skawarePackages.buildPackage` has.
