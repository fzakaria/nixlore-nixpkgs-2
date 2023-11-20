From: "bitfoo1" <bitfoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Mon, 20 Nov 2023 12:35:26 +0000
Message-ID: <240780.rc1399141306@nixpkgs.nixlore.dev>
In-Reply-To: <240780.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.patch.ba5c50be49fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1399141306
X-GitHub-Login: bitfoo1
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

```suggestion
services.gnome.core-utilities.enable = true;
```
