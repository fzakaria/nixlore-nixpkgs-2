From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: init at 0.0.2
Date: Sat, 16 Apr 2022 17:39:45 +0000
Message-ID: <167541.rc851653681@nixpkgs.nixlore.dev>
In-Reply-To: <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
References: <167541@nixpkgs.nixlore.dev> <167541.patch.e008bf75ab66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167541#discussion_r851653681
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starfetch/default.nix b/pkgs/tools/misc/starfetch/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "starfetch";
> +  version = "unstable-2022-04-06";

Since the maintainer is interested in this being packaged id advise they tag a version 0.0.1
People are more likely to package a release than a commit

https://github.com/Haruno19/starfetch/issues/1
