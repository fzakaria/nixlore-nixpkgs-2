From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundfont-arachno: init at 1.0
Date: Fri, 13 Oct 2023 12:15:26 +0000
Message-ID: <258963.rc1358182148@nixpkgs.nixlore.dev>
In-Reply-To: <258963.r1676355097@nixpkgs.nixlore.dev>
References: <258963@nixpkgs.nixlore.dev> <258963.r1676355097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258963#discussion_r1358182148
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/soundfonts/arachno/default.nix b/pkgs/data/soundfonts/arachno/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "arachno";
> +  version = "1.0";
> +
> +  # we can't use fetchurl since stdenv does not handle unpacking *.zip's by default.

nit: I don't think this comment is necessary.
