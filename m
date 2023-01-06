From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starspace: fix build on aarch64-darwin
Date: Fri, 06 Jan 2023 20:33:54 +0000
Message-ID: <208721.rc1063774626@nixpkgs.nixlore.dev>
In-Reply-To: <208721.rc1061011205@nixpkgs.nixlore.dev>
References: <208721@nixpkgs.nixlore.dev> <208721.rc1061011205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208721#discussion_r1063774626
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/starspace/default.nix b/pkgs/applications/science/machine-learning/starspace/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, stdenv, fetchFromGitHub, boost165, zlib }:
> +{ lib, stdenv, fetchFromGitHub, boost, zlib }:
>  
>  stdenv.mkDerivation rec {
>    pname = "starspace";
> -  version = "unstable-2021-01-17";
> +  version = "unstable-2019-12-13";

According to https://nixos.org/manual/nixpkgs/stable/#sec-package-naming:

> If a package is not a release but a commit from a repository, then the version attribute must be the date of that (fetched) commit. The date must be in "unstable-YYYY-MM-DD" format.

So I guess yes.
