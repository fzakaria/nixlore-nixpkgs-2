From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stegsolve: init at 1.3
Date: Mon, 15 Aug 2022 18:20:24 +0000
Message-ID: <184272.rc946009181@nixpkgs.nixlore.dev>
In-Reply-To: <184272.rc946007208@nixpkgs.nixlore.dev>
References: <184272@nixpkgs.nixlore.dev> <184272.rc946007208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184272#discussion_r946009181
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/stegsolve/default.nix b/pkgs/tools/graphics/stegsolve/default.nix
> @@ -0,0 +1,47 @@
> +{ lib, stdenv, fetchurl, jre, makeWrapper, copyDesktopItems, makeDesktopItem }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "stegsolve";
> +  version = "1.3";
> +
> +  src = fetchurl {
> +    # No versioned binary is published :(

There has only ever been a single published version as far as I can tell 🤷‍♀️
