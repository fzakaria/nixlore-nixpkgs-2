From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3.gnome-shell: clean up
Date: Mon, 13 Jul 2020 13:33:51 +0000
Message-ID: <93045.rc453652555@nixpkgs.nixlore.dev>
In-Reply-To: <93045.rc453558354@nixpkgs.nixlore.dev>
References: <93045@nixpkgs.nixlore.dev> <93045.rc453558354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93045#discussion_r453652555
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
> @@ -1,60 +1,81 @@
> [...]
> -, libstartup_notification, telepathy-glib, telepathy-logger, libXtst, unzip, glibcLocales, shared-mime-info
> -, libgweather, libcanberra-gtk3, librsvg, geoclue2, perl, docbook_xml_dtd_42, desktop-file-utils
> -, libpulseaudio, libical, gobject-introspection, wrapGAppsHook, libxslt, gcr
> -, accountsservice, gdk-pixbuf, gdm, upower, ibus, libnma, libgnomekbd, gnome-desktop
> -, gsettings-desktop-schemas, gnome-keyring, glib, gjs, mutter, evolution-data-server, gtk3
> -, sassc, systemd, gst_all_1, adwaita-icon-theme, gnome-bluetooth, gnome-clocks, gnome-settings-daemon
> -, gnome-autoar, asciidoc-full
> +{ fetchurl

I (and few other people) prefer that in packages that we maintain since it results in slightly cleaner diffs and makes `git blame` easier in the future.
