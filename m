From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Wed, 11 Nov 2020 01:39:10 +0000
Message-ID: <103253.rc521002009@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520968004@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520968004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r521002009
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, cmake }:
> +stdenv.mkDerivation rec {
> +
> +  pname = "LAStools-${version}";

fixed in 3681d4f280cfdc22c3c49f4f1e6d714e0881783d
