From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 01 Dec 2023 11:13:32 +0000
Message-ID: <240780.rc1411951829@nixpkgs.nixlore.dev>
In-Reply-To: <240780.rc1399141306@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.rc1399141306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1411951829
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -155,6 +178,21 @@ services.xserver.desktopManager.gnome = {
> [...]
>  ```
>  
> +Adding the `nautilus-open-terminal-any` extension including `gsettings` schemas:
> +
> +```nix
> +# Adds to `environment.pathsToLink` the path: `/share/nautilus-python/extensions`
> +# needed for nautilus Python extensions to work.
> +servuces,gnome.core-utilities.enable = true;

Thanks! Done.
