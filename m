From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] u001-font: init at unstable-2016-08-01
Date: Thu, 30 Jun 2022 22:06:21 +0000
Message-ID: <179732.rc911478416@nixpkgs.nixlore.dev>
In-Reply-To: <179732.patch.bcd503e7fc94@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev> <179732.patch.bcd503e7fc94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732#discussion_r911478416
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/u001/default.nix b/pkgs/data/fonts/u001/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "U001";
> +  pname = "u001";

IMO this is way too confusing, coupled with the fact that the package is essentially will be called `u001-font` in `all-packages.nix`. Maybe having a unified name would be better?
