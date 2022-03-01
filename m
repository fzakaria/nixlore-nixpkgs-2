From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Tue, 01 Mar 2022 13:07:54 +0000
Message-ID: <160462.rc816751909@nixpkgs.nixlore.dev>
In-Reply-To: <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.patch.451d5403f6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r816751909
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -4,7 +4,7 @@
>  , libXext, libXfixes, libXrender, libXtst, libXScrnSaver, nss, nspr, alsa-lib
>  , cups, expat, libuuid, at-spi2-core, libappindicator-gtk3, mesa
>  # Runtime dependencies:
> -, systemd, libnotify, libdbusmenu, libpulseaudio
> +, systemd, libnotify, libdbusmenu, libpulseaudio, xdg-utils

This is `.override`able so it should be good to go if someone wishes to replace `xdg-open`.
