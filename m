From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 02:39:31 +0000
Message-ID: <114449.rc588961776@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc583784769@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc583784769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r588961776
X-GitHub-Login: SuperSandro2000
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

I added some suggestions to this file. Generally a new line after each phase is how it is done.
