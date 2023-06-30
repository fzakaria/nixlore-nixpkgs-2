From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/gnome: Document how python nautilus extensions work
Date: Fri, 30 Jun 2023 20:51:08 +0000
Message-ID: <240780.rc1248276319@nixpkgs.nixlore.dev>
In-Reply-To: <240780.rc1248206654@nixpkgs.nixlore.dev>
References: <240780@nixpkgs.nixlore.dev> <240780.rc1248206654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240780#discussion_r1248276319
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.md b/nixos/modules/services/x11/desktop-managers/gnome.md
> @@ -116,6 +116,37 @@ Unfortunately, we lack a way for these to be managed in a completely declarative
> [...]
> +
> +Nautilus extensions can add additional functionality to Nautilus, usually via the right-click menu. Some of these extensions are dynamically loaded from `$NAUTILUS_4_EXTENSIONS_DIR` environment variable, which is automatically set if [](#opt-services.gnome.core-utilities.enable) is true (enabled by default if gnome is enabled).
> +
> +Many Python based extensions can be found on the wild, and some of which are even packaged in Nixpkgs, (for example: `nautilus-open-any-terminal`). To load these extensions, you'll have to add the package that loads Python extensions for Nautilus:
> +
> +```nix
> +environment.systemPackages = [
> +  gnome.nautilus-python

> Missing `pkgs`.

:+1:.
