From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 08:37:10 +0000
Message-ID: <182218.rc928097359@nixpkgs.nixlore.dev>
In-Reply-To: <182218.rc928095279@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev> <182218.rc928095279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928097359
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/misc/drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, stdenv, fetchzip, libusb, glibc, libGL, xorg, qtx11extras, wrapQtAppsHook, autoPatchelfHook, ... }:
> +
> +stdenv.mkDerivation {
> +  pname = "xp-pen-deco-01-v2-driver";

I don't think this really counts as versioning, since that's the official name of the tablet (the "XP-PEN Deco 01 v2" drawing tablet). It's more like a product name (the "iPhone 12") than a version number.
