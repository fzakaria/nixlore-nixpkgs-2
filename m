From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Mon, 27 Mar 2023 13:23:29 +0000
Message-ID: <216737.rc1149232609@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1113544831@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1113544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1149232609
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    glib
> +    gnome-desktop
> +    gnome-menus
> +    gnome.gnome-bluetooth_1_0
> +    gnome.gnome-settings-daemon
> +    gnome.mutter
> +    graphene
> +    gst_all_1.gstreamer

`playbin` is in [`gst_all_1.gst-plugins-base`](https://search.nixos.org/packages?channel=unstable&show=gst_all_1.gst-plugins-base&from=0&size=50&sort=relevance&type=packages)
