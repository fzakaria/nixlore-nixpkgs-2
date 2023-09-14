From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula-java: build from source
Date: Thu, 14 Sep 2023 05:31:40 +0000
Message-ID: <254251.rc1325374194@nixpkgs.nixlore.dev>
In-Reply-To: <254251.rc1323092341@nixpkgs.nixlore.dev>
References: <254251@nixpkgs.nixlore.dev> <254251.rc1323092341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254251#discussion_r1325374194
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tabula-java/default.nix b/pkgs/applications/misc/tabula-java/default.nix
> @@ -1,24 +1,37 @@
> -{ stdenv, lib, fetchurl, jre, makeWrapper }:
> +{ fetchFromGitHub
> +, jre
> +, lib
> +, makeWrapper
> +, maven

Done.
