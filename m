From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux: 1.3.1 -> 1.6.1
Date: Wed, 15 Mar 2023 14:06:27 +0000
Message-ID: <219322.rc1137135726@nixpkgs.nixlore.dev>
In-Reply-To: <219322.patch.9196dbce78a7@nixpkgs.nixlore.dev>
References: <219322@nixpkgs.nixlore.dev> <219322.patch.9196dbce78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219322#discussion_r1137135726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/whatsapp-for-linux/default.nix
> @@ -1,33 +1,20 @@
> [...]
> -, pkg-config
> -, webkitgtk
> -, wrapGAppsHook
> -}:
> +{ fetchFromGitHub, lib, stdenv, cmake, glib-networking, gst_all_1, gtkmm3
> +, libayatana-appindicator, libcanberra, libepoxy, libpsl, libdatrie, libdeflate
> +, libselinux, libsepol, libsysprof-capture, libthai, libxkbcommon, sqlite
> +, util-linuxMinimal, pcre, pcre2, pkg-config, webkitgtk, wrapGAppsHook, xorg }:

There is no need to reformat this condensed as it makes the diff hard to review
