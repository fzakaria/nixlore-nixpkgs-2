From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Tue, 19 Jul 2022 00:39:14 +0000
Message-ID: <181963.rc923963943@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923960106@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923960106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923963943
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, git, fetchgit }:
> +
> +stdenv.mkDerivation {

~~There is a compilation.~~ If you mean *the compilation by a C compiler* by *a compilation*, please ignore this because ble.sh's `make` process doesn't use it. Sorry for the noise.
