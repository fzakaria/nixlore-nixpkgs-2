From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add xdg-utils/bin to PATH
Date: Tue, 01 Mar 2022 15:28:37 +0000
Message-ID: <160462.rc816877534@nixpkgs.nixlore.dev>
In-Reply-To: <160462.rc816751909@nixpkgs.nixlore.dev>
References: <160462@nixpkgs.nixlore.dev> <160462.rc816751909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160462#discussion_r816877534
X-GitHub-Login: x10an14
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

Good to know, thanks! =)
