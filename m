From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] d-SEAMS,rang: Init at 1.0.1, 3.0.1
Date: Sat, 15 Aug 2020 09:35:22 +0000
Message-ID: <91611.rc470959300@nixpkgs.nixlore.dev>
In-Reply-To: <91611.patch.620f9049aed5@nixpkgs.nixlore.dev>
References: <91611@nixpkgs.nixlore.dev> <91611.patch.620f9049aed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91611#discussion_r470959300
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/d-seams/default.nix b/pkgs/applications/science/chemistry/d-seams/default.nix
> @@ -0,0 +1,32 @@
> +{ clangStdenv, stdenv, fetchurl, catch2, rang, fmt, libyamlcpp, cmake, eigen
> +, lua, luaPackages, liblapack, blas, lib, boost, gsl ? null }:
> +
> +clangStdenv.mkDerivation rec {
> +  version = "v1.0.1";
> +  pname = "d-SEAMS";
> +
> +  src = fetchurl {

Can we use 'fetchFromGitHub' here instead?
