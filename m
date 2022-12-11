From: "SubhrajyotiSen" <SubhrajyotiSen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] detekt: init at 1.22.0
Date: Sun, 11 Dec 2022 14:53:48 +0000
Message-ID: <205421.rc1045247039@nixpkgs.nixlore.dev>
In-Reply-To: <205421.rc1045071199@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev> <205421.rc1045071199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421#discussion_r1045247039
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchurl, unzip, makeWrapper, jre_headless }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "detekt";
> +  version = "1.22.0";
> +
> +  src = fetchurl {

Used `fetchFromGitHub` and also built from source
