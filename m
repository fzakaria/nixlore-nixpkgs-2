From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: install firmware manually
Date: Fri, 13 May 2022 01:25:39 +0000
Message-ID: <172774.rc871928614@nixpkgs.nixlore.dev>
In-Reply-To: <172774.patch.c07adb6e52a5@nixpkgs.nixlore.dev>
References: <172774@nixpkgs.nixlore.dev> <172774.patch.c07adb6e52a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172774#discussion_r871928614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, cabextract, fetchurl, fetchFromGitHub, libusb1 }:
> +{ lib, stdenv, cabextract, fetchurl, fetchFromGitHub, libusb1, xow_dongle-firmware }:

cabextract can be removed from here as well?
