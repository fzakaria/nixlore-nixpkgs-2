From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starspace: fix build on aarch64-darwin
Date: Fri, 06 Jan 2023 22:27:54 +0000
Message-ID: <208721.rc1063851381@nixpkgs.nixlore.dev>
In-Reply-To: <208721.rc1061011205@nixpkgs.nixlore.dev>
References: <208721@nixpkgs.nixlore.dev> <208721.rc1061011205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208721#discussion_r1063851381
X-GitHub-Login: mausch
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

Fair enough. Though I'd say put it in a separate commit at least?
