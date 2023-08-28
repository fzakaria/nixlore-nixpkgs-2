From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: init at 0.14.59
Date: Mon, 28 Aug 2023 17:27:58 +0000
Message-ID: <244694.rc1307710923@nixpkgs.nixlore.dev>
In-Reply-To: <244694.rc1275546236@nixpkgs.nixlore.dev>
References: <244694@nixpkgs.nixlore.dev> <244694.rc1275546236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244694#discussion_r1307710923
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/knxd/default.nix b/pkgs/servers/knxd/default.nix
> @@ -0,0 +1,49 @@
> +{ lib, stdenv, fetchFromGitHub, buildPackages
> +, autoreconfHook, pkg-config, indent, perl
> +, argp-standalone, fmt, libev
> +, withSystemd ? stdenv.isLinux, systemd
> +, withUsb ? stdenv.isLinux, libusb1

Well, should we drop darwin support and keep `libusb1` always enabled?
