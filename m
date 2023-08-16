From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 1.12.2 -> 2.0.0, yyjson: init at 0.7.0
Date: Wed, 16 Aug 2023 10:23:46 +0000
Message-ID: <249428.rc1295691931@nixpkgs.nixlore.dev>
In-Reply-To: <249428.patch.3409b70b8f97@nixpkgs.nixlore.dev>
References: <249428@nixpkgs.nixlore.dev> <249428.patch.3409b70b8f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249428#discussion_r1295691931
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yyjson/default.nix b/pkgs/development/libraries/yyjson/default.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +}:
> +
> +stdenv.mkDerivation rec {

Maybe use `finalAttrs` to be more verbose
