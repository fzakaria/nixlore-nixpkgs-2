From: "spacelatte" <spacelatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openfortivpn: fix on darwin
Date: Wed, 16 Feb 2022 12:15:41 +0000
Message-ID: <142854.rc807880738@nixpkgs.nixlore.dev>
In-Reply-To: <142854.rc807864581@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev> <142854.rc807864581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854#discussion_r807880738
X-GitHub-Login: spacelatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -1,11 +1,11 @@
>  { stdenv, lib, fetchFromGitHub, autoreconfHook, pkg-config
> -, openssl, ppp
> -, systemd ? null }:
> +, openssl
> +, ppp
> +, systemd
> +, withSystemd = stdenv.isLinux;
> +, withPpp = stdenv.isLinux;

honestly, i have no idea about nix (language)

just switched my macos over to nix (from my own set of bash scripts) to manage packages.

noticed this gem, tried with some tutorial changes, wanted to contribute.

thank you for your help and patience!
