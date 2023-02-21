From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Tue, 21 Feb 2023 20:53:51 +0000
Message-ID: <216737.rc1113556361@nixpkgs.nixlore.dev>
In-Reply-To: <216737.rc1113544831@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.rc1113544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1113556361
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

```shell
❯ nix-locate playbin                                
gnome.rygel.out                                  20,848 x /nix/store/0jcbd0lcr1i1s00by8j7khd5vzv2s7x1-rygel-0.42.0/lib/rygel-2.8/plugins/librygel-playbin.so
gnome.rygel.out                                     183 r /nix/store/0jcbd0lcr1i1s00by8j7khd5vzv2s7x1-rygel-0.42.0/lib/rygel-2.8/plugins/playbin.plugin
gst_all_1.gstreamermm.dev                        26,598 r /nix/store/1w6h2ymfr0n9gsvpqp7b98pdhyz1sgy7-gstreamermm-1.10.0-dev/include/gstreamermm-1.0/gstreamermm/playbin.h
gst_all_1.gstreamermm.dev                         1,157 r /nix/store/1w6h2ymfr0n9gsvpqp7b98pdhyz1sgy7-gstreamermm-1.10.0-dev/include/gstreamermm-1.0/gstreamermm/private/playbin_p.h
```
