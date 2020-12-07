From: "yeetpro420" <yeetpro420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.4 -> 0.5
Date: Mon, 07 Dec 2020 19:03:09 +0000
Message-ID: <106264.rc537754233@nixpkgs.nixlore.dev>
In-Reply-To: <106264.rc537739991@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev> <106264.rc537739991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264#discussion_r537754233
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -1,35 +1,25 @@
> -{ mkDerivation, lib, fetchFromGitHub, qmake, libusb1, hidapi, pkg-config, fetchpatch }:
> +{ stdenv, lib, fetchFromGitLab, qt5, libusb1, hidapi, pkg-config }:

Sorry, I used `pkgs.callPackage` and not `pkgs.libsForQt5.callPackage` in testing, fixed in rebase
