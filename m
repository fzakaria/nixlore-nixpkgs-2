From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Update Gambit, Gerbil, Glow
Date: Tue, 08 Aug 2023 06:47:09 +0000
Message-ID: <247840.rc1286667001@nixpkgs.nixlore.dev>
In-Reply-To: <247840.patch.d676fab367b1@nixpkgs.nixlore.dev>
References: <247840@nixpkgs.nixlore.dev> <247840.patch.d676fab367b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247840#discussion_r1286667001
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/ftw.nix b/pkgs/development/compilers/gerbil/ftw.nix
> @@ -0,0 +1,27 @@
> +{ lib, fetchFromGitHub, gerbilPackages, ... }:
> +
> +{
> +  pname = "ftw";
> +  version = "unstable-2022-01-14";
> +  git-version = "8ba16b3";
> +  softwareName = "FTW: For The Web!";
> +  gerbil-package = "drewc/smug";

Stupid question: elsewhere pname and gerbil-package are related but not here, what is going on?
