From: "cosarara" <cosarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosemu2: init at git 2020-11-04
Date: Mon, 07 Dec 2020 17:43:13 +0000
Message-ID: <102819.rc537700329@nixpkgs.nixlore.dev>
In-Reply-To: <102819.rc529964158@nixpkgs.nixlore.dev>
References: <102819@nixpkgs.nixlore.dev> <102819.rc529964158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102819#discussion_r537700329
X-GitHub-Login: cosarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosemu2/default.nix b/pkgs/misc/emulators/dosemu2/default.nix
> @@ -0,0 +1,73 @@
> +{ stdenv, fetchFromGitHub, fetchurl,
> +bison, flex, SDL2, udev, libslirp, json_c, autoconf, automake,
> +pkg-config, libbsd, hexdump, slang, xorg, readline, libao,
> +gpm, munt, libieee1284 }:
> +stdenv.mkDerivation {
> +  name = "dosemu2";

The source is a recent git commit, not a released version.
