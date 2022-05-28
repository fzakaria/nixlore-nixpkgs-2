From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add withDefaultFonts argument
Date: Sat, 28 May 2022 13:31:44 +0000
Message-ID: <174950.rc884135531@nixpkgs.nixlore.dev>
In-Reply-To: <174950.rc883996431@nixpkgs.nixlore.dev>
References: <174950@nixpkgs.nixlore.dev> <174950.rc883996431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174950#discussion_r884135531
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -3,6 +3,7 @@
>  , glib, gtk3, gnome, gsettings-desktop-schemas, gn, fetchgit
>  , libva, pipewire, wayland
>  , gcc, nspr, nss, runCommand
> +, fontconfig, roboto, twitter-color-emoji, makeFontsConf

@NorfairKing But this is because Chromium crashes headlessly without emojis in your tests, right?
