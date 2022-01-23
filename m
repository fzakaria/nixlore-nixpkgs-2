From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SwayNotificationCenter: init at 0.3
Date: Sun, 23 Jan 2022 03:16:42 +0000
Message-ID: <154259.rc790208759@nixpkgs.nixlore.dev>
In-Reply-To: <154259.rc782040932@nixpkgs.nixlore.dev>
References: <154259@nixpkgs.nixlore.dev> <154259.rc782040932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154259#discussion_r790208759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ gobject-introspection meson ninja pkg-config vala wrapGAppsHook ];
> +
> +  buildInputs = [ dbus dbus-glib gdk-pixbuf glib gtk-layer-shell gtk3 json-glib libhandy librsvg ];
> +
> +  meta = with lib; {
> +    description = "A simple notification daemon with a gui built for Sway";

```suggestion
    description = "Simple notification daemon with a GUI built for Sway";
```
