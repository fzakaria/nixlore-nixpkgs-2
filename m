From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Wed, 26 Aug 2020 23:49:04 +0000
Message-ID: <95392.rc477702554@nixpkgs.nixlore.dev>
In-Reply-To: <95392.rc476425192@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.rc476425192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r477702554
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, mkDerivation, dpkg, fetchurl, qtbase }:
> +
> +let
> +  version = "21.7.0.0";

They are pretty bad at software distribution honestly speaking. Not only do they not publish the version number (gotta dig for it in the deb metadata) but they also do not maintain stable URI for the past releases.
