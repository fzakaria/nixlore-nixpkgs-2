From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Update Gambit, Gerbil, Glow
Date: Sun, 07 Mar 2021 16:56:48 +0000
Message-ID: <114449.rc589057904@nixpkgs.nixlore.dev>
In-Reply-To: <114449.rc588961812@nixpkgs.nixlore.dev>
References: <114449@nixpkgs.nixlore.dev> <114449.rc588961812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114449#discussion_r589057904
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-utils.nix b/pkgs/development/compilers/gerbil/gerbil-utils.nix
> @@ -1,19 +1,17 @@
> -{ lib, fetchFromGitHub, gerbil-unstable, gerbil-support, gambit-support }:
> -
> -gerbil-support.gerbilPackage {
> +{ lib, fetchFromGitHub, ... }:
> +{

Nope, doing this breaks the build.
