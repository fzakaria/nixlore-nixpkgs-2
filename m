From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sound-of-sorting: 2017-12-23 -> unstable-2022-10-12
Date: Fri, 14 Oct 2022 03:32:43 +0000
Message-ID: <195895.rc995308484@nixpkgs.nixlore.dev>
In-Reply-To: <195895.patch.6dfed5d51ab5@nixpkgs.nixlore.dev>
References: <195895@nixpkgs.nixlore.dev> <195895.patch.6dfed5d51ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195895#discussion_r995308484
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sound-of-sorting/default.nix b/pkgs/misc/sound-of-sorting/default.nix
> @@ -1,23 +1,19 @@
> -{ lib, stdenv, fetchFromGitHub, SDL2, wxGTK } :
> +{ lib, stdenv, fetchFromGitHub, pkg-config, SDL2, wxGTK32, Cocoa }:
>  
>  stdenv.mkDerivation rec {

Please remove the now useless `rec`.

Also update the meta.license to `gpl3Plus`.
