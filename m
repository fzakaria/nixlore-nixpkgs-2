From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sat, 27 Feb 2021 09:01:45 +0000
Message-ID: <114449.rc584093161@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583784769@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583784769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r584093161
X-GitHub-Login: 7c6f434c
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

I would bet on vertical whitespace, like a newline right after that position.
