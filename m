From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: 3.5.6 -> 3.6.0
Date: Wed, 12 Jul 2023 08:13:03 +0000
Message-ID: <242531.rc1260780641@nixpkgs.nixlore.dev>
In-Reply-To: <242531.patch.6543a56a0e77@nixpkgs.nixlore.dev>
References: <242531@nixpkgs.nixlore.dev> <242531.patch.6543a56a0e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242531#discussion_r1260780641
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -1,19 +1,19 @@
>  { lib, stdenv, fetchurl, makeWrapper, makeDesktopItem, zlib, glib, libpng, freetype, openssl
>  , xorg, fontconfig, qtbase, qtwebengine, qtwebchannel, qtsvg, qtwebsockets, xkeyboard_config
> -, alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, llvmPackages_10, writeShellScriptBin
> +, alsa-lib, libpulseaudio ? null, libredirect, quazip, which, unzip, perl, llvmPackages

It might be worth keeping this pined as `llvmPackages_16` given that dependency has broken it before. But I rarely use team speak any more (because of discord) so either look good to me.
