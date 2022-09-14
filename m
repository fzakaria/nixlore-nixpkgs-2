From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Wed, 14 Sep 2022 17:19:19 +0000
Message-ID: <180325.rc971098463@nixpkgs.nixlore.dev>
In-Reply-To: <180325.rc971062971@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.rc971062971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r971098463
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, Foundation }:

@SuperSandro2000
