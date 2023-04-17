From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 11:51:34 +0000
Message-ID: <225401.rc1168570348@nixpkgs.nixlore.dev>
In-Reply-To: <225401.patch.f252bac1497f@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.patch.f252bac1497f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168570348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/drush-launcher/default.nix b/pkgs/development/tools/misc/drush-launcher/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchurl, fetchFromGitHub, php, which, makeWrapper, bash, coreutils, ncurses }:

there are many unused inputs here
