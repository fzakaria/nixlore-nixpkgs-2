From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Sun, 11 Apr 2021 15:19:27 +0000
Message-ID: <119081.rc611203890@nixpkgs.nixlore.dev>
In-Reply-To: <119081.rc611194172@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.rc611194172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r611203890
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenv, fetchFromGitHub, git, libftdi }:
> +
> +stdenv.mkDerivation rec {
> +  name = "infnoise";
> +
> +  src = fetchFromGitHub {
> +    owner = "13-37-org";

I believe waywardgeek started this project, and  13-37-org commercialized it. Looking at releases and commits, it seems that 13-37-org is the current maintainer of the project. Debian is also using the 13-37-org repo (haven't checked other distro's).
