From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] febio: init at 3.5.1
Date: Mon, 21 Feb 2022 15:44:49 +0000
Message-ID: <161222.rc811250340@nixpkgs.nixlore.dev>
In-Reply-To: <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
References: <161222@nixpkgs.nixlore.dev> <161222.patch.e1edefa15766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161222#discussion_r811250340
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/febio/default.nix b/pkgs/development/libraries/febio/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, boost, eigen, libxml2, mpi, python3
> +, mklSupport ? true, mkl
> +}:
> +
> +with lib;

global `with` is discouraged, because it can to weird shadowing artifacts
