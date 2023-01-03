From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starspace: fix build on aarch64-darwin
Date: Tue, 03 Jan 2023 22:40:21 +0000
Message-ID: <208721.rc1061011205@nixpkgs.nixlore.dev>
In-Reply-To: <208721.patch.787f337dc106@nixpkgs.nixlore.dev>
References: <208721@nixpkgs.nixlore.dev> <208721.patch.787f337dc106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208721#discussion_r1061011205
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

Hmm 2021-01-17 was the date the package was created, not the date of the last commit of the repo. Very unfortunate. Not sure it's worth changing it?
