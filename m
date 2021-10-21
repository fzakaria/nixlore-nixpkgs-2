From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Thu, 21 Oct 2021 11:08:36 +0000
Message-ID: <142368.rc733567408@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733567408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, codec2 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "lpcnetfreedv";
> +  version = "2021-06-29";
> +  dataVersion = "191005_v1.0";

Please move this...
