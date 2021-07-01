From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkra1n: init at 0.12.4
Date: Thu, 01 Jul 2021 08:34:36 +0000
Message-ID: <128798.rc662093220@nixpkgs.nixlore.dev>
In-Reply-To: <128798.rc661859359@nixpkgs.nixlore.dev>
References: <128798@nixpkgs.nixlore.dev> <128798.rc661859359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128798#discussion_r662093220
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/checkra1n/default.nix b/pkgs/development/mobile/checkra1n/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "checkra1n";
> +  version = "0.12.4";
> +
> +  src = fetchurl {
> +    url = "https://assets.checkra.in/downloads/linux/cli/x86_64/dac9968939ea6e6bfbdedeb41d7e2579c4711dc2c5083f91dced66ca397dc51d/checkra1n";

I'll see if they provide versioned downloads, but I'm not sure
