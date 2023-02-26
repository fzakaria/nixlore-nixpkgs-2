From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spandsp: fix cross compilation
Date: Sun, 26 Feb 2023 17:46:21 +0000
Message-ID: <218477.rc1118125573@nixpkgs.nixlore.dev>
In-Reply-To: <218477.patch.6b0e09670d4b@nixpkgs.nixlore.dev>
References: <218477@nixpkgs.nixlore.dev> <218477.patch.6b0e09670d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218477#discussion_r1118125573
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
> @@ -1,7 +1,18 @@
> -{ lib, stdenv, fetchurl, audiofile, libtiff, buildPackages }:
> +{ lib, stdenv, fetchurl, audiofile, libtiff, buildPackages
> +, fetchpatch
> +, autoreconfHook }:

I'd complain about the missing empty line after this, but since you already have [another PR](https://github.com/NixOS/nixpkgs/pull/218480) open to reformat this, I won't. :)
