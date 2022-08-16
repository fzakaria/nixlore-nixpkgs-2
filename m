From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Tue, 16 Aug 2022 14:10:44 +0000
Message-ID: <186604.rc946829076@nixpkgs.nixlore.dev>
In-Reply-To: <186604.rc946763911@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev> <186604.rc946763911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#discussion_r946829076
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sigrok-firmware-fx2lafw/default.nix b/pkgs/development/tools/sigrok-firmware-fx2lafw/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, sdcc
> +}: stdenv.mkDerivation (finalAttrs: {

Done. Is there a recommendation/guideline whether to prefer `finalAttrs` or `rec`? It appeared to me that `finalAttrs` was meant to overcome `rec` and was preferred.
