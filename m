From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.cctz: fix build
Date: Tue, 20 Sep 2022 08:46:22 +0000
Message-ID: <180325.rc975063395@nixpkgs.nixlore.dev>
In-Reply-To: <180325.rc971062971@nixpkgs.nixlore.dev>
References: <180325@nixpkgs.nixlore.dev> <180325.rc971062971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180325#discussion_r975063395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cctz/default.nix b/pkgs/development/libraries/cctz/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchFromGitHub, darwin }:
> +{ lib, stdenv, fetchFromGitHub, Foundation }:

No, this requires an inherit in top-level. There should be plenty of examples of you search for Foundation in top-level.
