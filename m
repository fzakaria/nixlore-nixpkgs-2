From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Infnoise: init at master
Date: Thu, 15 Apr 2021 16:33:08 +0000
Message-ID: <119081.rc614221887@nixpkgs.nixlore.dev>
In-Reply-To: <119081.rc614204009@nixpkgs.nixlore.dev>
References: <119081@nixpkgs.nixlore.dev> <119081.rc614204009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119081#discussion_r614221887
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/infnoise/default.nix b/pkgs/misc/drivers/infnoise/default.nix
> @@ -0,0 +1,43 @@
> +{ lib, stdenv, fetchFromGitHub, libftdi }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "infnoise";
> +  version = "2019-08-12";

Makes sense
