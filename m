From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xorg: improve splicing situtation
Date: Fri, 11 Nov 2022 03:16:55 +0000
Message-ID: <199912.rc1019794671@nixpkgs.nixlore.dev>
In-Reply-To: <199912.patch.7e00495eae9f@nixpkgs.nixlore.dev>
References: <199912@nixpkgs.nixlore.dev> <199912.patch.7e00495eae9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199912#discussion_r1019794671
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -4,8 +4,9 @@
>    freetype, tradcpp, fontconfig, meson, ninja, ed, fontforge,
>    libGL, spice-protocol, zlib, libGLU, dbus, libunwind, libdrm,
>    mesa, udev, bootstrap_cmds, bison, flex, clangStdenv, autoreconfHook,
> -  mcpp, libepoxy, openssl, pkg-config, llvm, libxslt,
> -  ApplicationServices, Carbon, Cocoa, Xplugin
> +  mcpp, libepoxy, openssl, pkg-config, llvm, libxslt, libxcrypt,
> +  ApplicationServices, Carbon, Cocoa, Xplugin,
> +  xorg

I don't see why `xorg` is here and used instead of `self` below. That seems wrong.
