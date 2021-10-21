From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord,discord-ptb,discord-canary: added variant with Wayland support
Date: Thu, 21 Oct 2021 21:00:38 +0000
Message-ID: <142031.rc734042688@nixpkgs.nixlore.dev>
In-Reply-To: <142031.patch.335e8aa59f3c@nixpkgs.nixlore.dev>
References: <142031@nixpkgs.nixlore.dev> <142031.patch.335e8aa59f3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142031#discussion_r734042688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/base.nix b/pkgs/applications/networking/instant-messengers/discord/base.nix
> @@ -5,7 +5,9 @@
>  , libX11, libXScrnSaver, libXcomposite, libXcursor, libXdamage, libXext
>  , libXfixes, libXi, libXrandr, libXrender, libXtst, libxcb, libxshmfence
>  , mesa, nspr, nss, pango, systemd, libappindicator-gtk3, libdbusmenu
> -, writeScript, common-updater-scripts
> +, writeScript, common-updater-scripts,
> +
> +  useWayland ? false

```suggestion
, writeScript, common-updater-scripts
, useWayland ? false
```
