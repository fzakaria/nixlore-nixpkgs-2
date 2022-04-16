From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kabeljau: init at 1.0.1
Date: Sat, 16 Apr 2022 17:38:47 +0000
Message-ID: <168930.rc851653556@nixpkgs.nixlore.dev>
In-Reply-To: <168930.rc851652159@nixpkgs.nixlore.dev>
References: <168930@nixpkgs.nixlore.dev> <168930.rc851652159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168930#discussion_r851653556
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kabeljau/default.nix b/pkgs/games/kabeljau/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitea, bash, dialog, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "kabeljau";
> +  version = "unstable-2022-04-16";

> d also say since this is quite niche this should go in a NUR https://github.com/nix-community/NUR
Or add a default.nix/flake.nix to the repo to package it

Why can't it go in Nixpkgs? There are many niche package in Nixpkgs. Making a flake in the project's repo just makes it less convenient to install.
