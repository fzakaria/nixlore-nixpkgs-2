From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Sun, 25 Oct 2026 18:58:42 +0000
Message-ID: <245511.rc4372004360@nixpkgs.nixlore.dev>
In-Reply-To: <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev> <245511.patch.cad8b680f038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#discussion_r4372004360
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -46,7 +46,7 @@ let
>      ncurses # tools/kwboot
>      libuuid # tools/mkeficapsule
>      gnutls # tools/mkeficapsule
> -    openssl # tools/mkimage and tools/env/fw_printenv
> +    openssl # tools/mkimage

nit: Is openssl required for `ubootEnvTools`? Maybe it should stay noted here.
