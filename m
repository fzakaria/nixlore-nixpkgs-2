From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stegsolve: init at 1.3
Date: Mon, 15 Aug 2022 18:30:36 +0000
Message-ID: <184272.rc946016782@nixpkgs.nixlore.dev>
In-Reply-To: <184272.rc946007208@nixpkgs.nixlore.dev>
References: <184272@nixpkgs.nixlore.dev> <184272.rc946007208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184272#discussion_r946016782
X-GitHub-Login: ajs124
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

`1.3` sort of implies otherwise, but if it hasn't changed for a long time, maybe it's fine?

idk if we really have a policy on this kind of thing. even if the link contains a version, it can just be republished and I've personally seen this on more than one occasion, in the past.
