From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: 3.5.6 -> 3.6.0
Date: Wed, 12 Jul 2023 15:29:25 +0000
Message-ID: <242531.rc1261356001@nixpkgs.nixlore.dev>
In-Reply-To: <242531.rc1260780641@nixpkgs.nixlore.dev>
References: <242531@nixpkgs.nixlore.dev> <242531.rc1260780641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242531#discussion_r1261356001
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -1,19 +1,19 @@
>  { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, zlib, glib, libpng, freetype, openssl
>  , xorg, fontconfig, qtbase, qtwebengine, qtwebchannel, qtsvg, qtwebsockets, xkeyboard_config
> -, alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, llvmPackages_10, writeShellScriptBin
> +, alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, perl, llvmPackages

We now know what causes this. When it happens again, I'll know how to fix it.
