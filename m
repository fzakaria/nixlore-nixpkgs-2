From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: init at unstable-2022-02-07
Date: Sat, 10 Dec 2022 06:43:24 +0000
Message-ID: <204644.rc1044997580@nixpkgs.nixlore.dev>
In-Reply-To: <204644.rc1044865930@nixpkgs.nixlore.dev>
References: <204644@nixpkgs.nixlore.dev> <204644.rc1044865930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204644#discussion_r1044997580
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd2/default.nix b/pkgs/tools/misc/usbmuxd2/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, pkg-config
> +, libimobiledevice
> +, libusb1
> +, avahi
> +, clang
> +}: let
> +
> +  libgeneral = clangStdenv.mkDerivation rec {

This library is only used by projects of tihmstar. No other project is packaged yet here so for now I wouldn't package it at top-level
