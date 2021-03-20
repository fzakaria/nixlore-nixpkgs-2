From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Sat, 20 Mar 2021 07:07:00 +0000
Message-ID: <101454.rc598074990@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc598003489@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc598003489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r598074990
X-GitHub-Login: arapov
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

Yeah, I was curious about it when I was typing "0.0". Thanks
