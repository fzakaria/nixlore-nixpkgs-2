From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knxd: init at 0.14.59
Date: Thu, 10 Aug 2023 20:24:47 +0000
Message-ID: <244694.rc1290642891@nixpkgs.nixlore.dev>
In-Reply-To: <244694.rc1275546236@nixpkgs.nixlore.dev>
References: <244694@nixpkgs.nixlore.dev> <244694.rc1275546236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244694#discussion_r1290642891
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

@SuperSandro2000 is it OK?
