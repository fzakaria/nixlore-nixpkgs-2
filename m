From: "maj0e" <maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Wed, 21 Sep 2022 20:54:10 +0000
Message-ID: <180325.rc976976844@nixpkgs.nixlore.dev>
In-Reply-To: <180325.rc971062971@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.rc971062971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r976976844
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, Foundation }:

Hi, thanks for the feedback. I finally found some time to fix this, like you suggested. I added the inherit to the top-level and updated the PR. The build works fine now for pkgs and pkgsStatic.
