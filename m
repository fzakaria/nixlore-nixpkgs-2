From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karate: init at 1.2.0
Date: Fri, 20 May 2022 16:03:29 +0000
Message-ID: <158007.rc878308171@nixpkgs.nixlore.dev>
In-Reply-To: <158007.patch.fe4fbbd5cd86@nixpkgs.nixlore.dev>
References: <158007@nixpkgs.nixlore.dev> <158007.patch.fe4fbbd5cd86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158007#discussion_r878308171
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/karate/default.nix b/pkgs/development/tools/karate/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenvNoCC, pkgs, fetchurl, jre, makeWrapper }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "karate";
> +  version = "1.2.0";

Please update the PR title to match
