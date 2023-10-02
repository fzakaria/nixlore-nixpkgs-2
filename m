From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Mon, 02 Oct 2023 06:28:39 +0000
Message-ID: <257470.rc1342315352@nixpkgs.nixlore.dev>
In-Reply-To: <257470.patch.67f2ad5e8806@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev> <257470.patch.67f2ad5e8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#discussion_r1342315352
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, cmake }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

This isn't used in this commit.
