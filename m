From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:09:28 +0000
Message-ID: <186484.rc1193144725@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.495b1c0110c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r1193144725
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -94,6 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # Patch from arch-community
>    # https://github.com/archlinux/svntogit-community/blob/c8d53dd1734df7ab15931f7fad0c9acb8386904c/trunk/avr-size.patch
>    ++ lib.optional targetPlatform.isAvr ./avr-size.patch
> +  # Adds support for SerenityOS target
> +  # https://github.com/SerenityOS/serenity/blob/cff303bd6983cd05848b6f43fb93ec9f346ae9ab/Toolchain/Patches/binutils/0001-Add-support-for-SerenityOS.patch

Is the patch modified from Serenity's version at all, or could we use fetchurl?
