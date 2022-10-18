From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update ayatana-ido, libayatana-indicator, libayatana-appindicator
Date: Tue, 18 Oct 2022 21:19:49 +0000
Message-ID: <196581.rc998722565@nixpkgs.nixlore.dev>
In-Reply-To: <196581.patch.1b5d09f8223a@nixpkgs.nixlore.dev>
References: <196581@nixpkgs.nixlore.dev> <196581.patch.1b5d09f8223a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196581#discussion_r998722565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -1,40 +1,34 @@
> [...]
> +, gtk3, libayatana-indicator, libdbusmenu-gtk3
> +, vala
>  , gobject-introspection
> -, gtkVersion ? "3"
> -, gtk2, libayatana-indicator-gtk2, libdbusmenu-gtk2
> -, gtk3, libayatana-indicator-gtk3, libdbusmenu-gtk3
> -, dbus-glib,
> +#, dbus-glib,

```suggestion
```
