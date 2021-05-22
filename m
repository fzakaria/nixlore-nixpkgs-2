From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stlink: add withGUI option
Date: Sat, 22 May 2021 14:07:13 +0000
Message-ID: <124017.rc637408215@nixpkgs.nixlore.dev>
In-Reply-To: <124017.rc637401922@nixpkgs.nixlore.dev>
References: <124017@nixpkgs.nixlore.dev> <124017.rc637401922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124017#discussion_r637408215
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -1,4 +1,13 @@
> -{ lib, stdenv, fetchFromGitHub, cmake, libusb1 }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, cmake
> +, libusb1
> +, gtk3
> +, pkgconfig

Thank you for the explanation. I wondered about that failure. I'll fix.
