From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Mon, 17 Aug 2020 14:45:44 +0000
Message-ID: <95671.rc471529481@nixpkgs.nixlore.dev>
In-Reply-To: <95671.rc471453600@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev> <95671.rc471453600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#discussion_r471529481
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/games/aisleriot/default.nix b/pkgs/desktops/gnome-3/games/aisleriot/default.nix
> @@ -1,23 +1,31 @@
> [...]
> -  configureFlags = [
> -    "--with-card-theme-formats=svg"
> -    "--with-platform=gtk-only" # until they remove GConf
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    meson
> +    pkgconfig
> +    intltool

Removed from dependency list. Thnaks
