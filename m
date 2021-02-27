From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sat, 27 Feb 2021 04:36:17 +0000
Message-ID: <114449.rc584037977@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583784769@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583784769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r584037977
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/glow-lang.nix b/pkgs/development/compilers/gerbil/glow-lang.nix
> @@ -0,0 +1,42 @@
> +{ lib, fetchFromGitLab, gerbil-support, gerbilPackages, gerbil, ... }:
> +rec {
> +  pname = "glow-lang";
> +  version = "unstable-2021-02-26";
> +  git-version = "0.1.0";
> +  softwareName = "Glow";
> +  gerbil-package = "mukn/glow";
> +  version-path = "version";

Not sure what whitespace you want where.
