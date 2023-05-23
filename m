From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nut: update forgotten FOD, various cleanups
Date: Tue, 23 May 2023 08:54:09 +0000
Message-ID: <233031.rc1201842526@nixpkgs.nixlore.dev>
In-Reply-To: <233031.rc1201765259@nixpkgs.nixlore.dev>
References: <233031@nixpkgs.nixlore.dev> <233031.rc1201765259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233031#discussion_r1201842526
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
> @@ -1,5 +1,5 @@
> -{ lib, stdenv, fetchurl, substituteAll, pkg-config, neon, libusb-compat-0_1, openssl, udev, avahi, freeipmi
> -, libtool, makeWrapper, autoreconfHook, fetchpatch
> +{ lib, stdenv, fetchurl, substituteAll, pkg-config, neon, libusb, openssl, udev, avahi, freeipmi

OfBorg was complaining about `libusb`, but it could be that OfBorg tries to enforce cleanups with respect to aliases (?).
