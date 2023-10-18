From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-tm-m30ii: init at 3.0.0.0
Date: Wed, 18 Oct 2023 20:57:08 +0000
Message-ID: <241780.rc1364526711@nixpkgs.nixlore.dev>
In-Reply-To: <241780.patch.d78604229718@nixpkgs.nixlore.dev>
References: <241780@nixpkgs.nixlore.dev> <241780.patch.d78604229718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241780#discussion_r1364526711
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-tm-m30ii/default.nix b/pkgs/misc/drivers/epson-tm-m30ii/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchurl, cups, cmake }:
> +
> +stdenv.mkDerivation {

I'd also recommend using the modern version `stdenv.mkDerivation(finalAttrs: {`.
