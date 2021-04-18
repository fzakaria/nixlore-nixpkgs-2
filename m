From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xf86inputlibinput: 1.0.0 -> 1.0.1
Date: Sun, 18 Apr 2021 22:14:48 +0000
Message-ID: <119831.rc615461786@nixpkgs.nixlore.dev>
In-Reply-To: <119831.patch.286c1918da72@nixpkgs.nixlore.dev>
References: <119831@nixpkgs.nixlore.dev> <119831.patch.286c1918da72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119831#discussion_r615461786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -1717,11 +1717,11 @@ lib.makeScope newScope (self: with self; {
>    }) {};
>  
>    xf86inputlibinput = callPackage ({ stdenv, pkg-config, fetchurl, xorgproto, libinput, xorgserver }: stdenv.mkDerivation {
> -    name = "xf86-input-libinput-1.0.0";
> +    name = "xf86-input-libinput-1.0.1";

Any particular reason we don't move to pname/version here?
