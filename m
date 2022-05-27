From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Fri, 27 May 2022 21:46:34 +0000
Message-ID: <174950.rc883996431@nixpkgs.nixlore.dev>
In-Reply-To: <174950.patch.077503988450@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev> <174950.patch.077503988450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#discussion_r883996431
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -3,6 +3,7 @@
>  , glib, gtk3, gnome, gsettings-desktop-schemas, gn, fetchgit
>  , libva, pipewire, wayland
>  , gcc, nspr, nss, runCommand
> +, fontconfig, roboto, twitter-color-emoji, makeFontsConf

Hm, those two fonts (roboto and twitter-color-emoji) seem kind of arbitrary to me. Why them? What if a website uses some other font? I'm afraid the solution doesn't scale well.
