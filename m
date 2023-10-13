From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: add some lua packages
Date: Fri, 13 Oct 2023 10:39:03 +0000
Message-ID: <260759.rc1358093270@nixpkgs.nixlore.dev>
In-Reply-To: <260759.patch.d986e93072a3@nixpkgs.nixlore.dev>
References: <260759@nixpkgs.nixlore.dev> <260759.patch.d986e93072a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260759#discussion_r1358093270
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sol2/default.nix b/pkgs/development/libraries/sol2/default.nix
> @@ -0,0 +1,36 @@
> +{ fetchFromGitHub
> +, lib
> +, stdenv
> +, cmake
> +, lua
> +}:
> +stdenv.mkDerivation rec{

I like the `finalAttrs` convention used recenty that avoids the `rec` here
