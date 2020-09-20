From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Sun, 20 Sep 2020 01:50:12 +0000
Message-ID: <96987.rc491640816@nixpkgs.nixlore.dev>
In-Reply-To: <96987.rc482744153@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.rc482744153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r491640816
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,23 +1,24 @@
> -{stdenv, fetchurl, audiofile, libtiff}:
> +{ stdenv, fetchFromGitHub, audiofile, libtiff, autoreconfHook }:
>  stdenv.mkDerivation rec {
> -  version = "0.0.6";
> +  version = "3.0.0";

Maybe. I don't remember what else uses this and generally we try to avoid multiple versions of libraries, but in this case it seems reasonable to duplicate.
