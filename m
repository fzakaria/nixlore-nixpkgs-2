From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openasar: add unzip; remove autoupdater; unstable-2022-06-10 -> unstable-2022-06-27
Date: Fri, 01 Jul 2022 21:49:59 +0000
Message-ID: <179808.rc912265131@nixpkgs.nixlore.dev>
In-Reply-To: <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
References: <179808@nixpkgs.nixlore.dev> <179808.patch.78abe603afef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179808#discussion_r912265131
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -4,8 +4,8 @@
>  , glib, gtk3, libcxx, libdrm, libnotify, libpulseaudio, libuuid, libX11
>  , libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext, libXfixes
>  , libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence, mesa, nspr, nss
> -, pango, systemd, libappindicator-gtk3, libdbusmenu, writeScript
> -, common-updater-scripts }:
> +, pango, systemd, libappindicator-gtk3, libdbusmenu, unzip, writeScript

```suggestion
, pango, systemd, libappindicator-gtk3, libdbusmenu, writeScript
```
