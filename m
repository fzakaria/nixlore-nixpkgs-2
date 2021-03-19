From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Fri, 19 Mar 2021 22:23:10 +0000
Message-ID: <101454.rc598003489@nixpkgs.nixlore.dev>
In-Reply-To: <101454.patch.fe7cb7e29f0b@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.patch.fe7cb7e29f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r598003489
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub, buildPackages }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "meson64-tools";
> +  version = "0.0";

This should be some form of date based version, although the exact format is subject to some debate: https://github.com/NixOS/nixpkgs/pull/100833. I'd suggest `unstable-YYYY-MM-DD` since that is the most common and it will just become part of the eventual treewide change.
