From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: add some lua packages
Date: Fri, 13 Oct 2023 13:07:11 +0000
Message-ID: <260759.rc1358243347@nixpkgs.nixlore.dev>
In-Reply-To: <260759.rc1358093270@nixpkgs.nixlore.dev>
References: <260759@nixpkgs.nixlore.dev> <260759.rc1358093270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260759#discussion_r1358243347
X-GitHub-Login: mrcjkb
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

TIL
