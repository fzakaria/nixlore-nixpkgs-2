From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Mon, 19 Sep 2022 21:50:05 +0000
Message-ID: <180325.rc974717587@nixpkgs.nixlore.dev>
In-Reply-To: <180325.rc971062971@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.rc971062971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r974717587
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, Foundation }:

Hi @maj0e. I have not forgotten this here. I asked again for Sandro to have a look. In case he does not answer (he usually does), we can revert it.
