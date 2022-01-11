From: "coolshaurya" <coolshaurya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SwayNotificationCenter: init at 0.3
Date: Tue, 11 Jan 2022 11:07:05 +0000
Message-ID: <154259.rc782040932@nixpkgs.nixlore.dev>
In-Reply-To: <154259.patch.ec3c2071785f@nixpkgs.nixlore.dev>
References: <154259@nixpkgs.nixlore.dev> <154259.patch.ec3c2071785f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154259#discussion_r782040932
X-GitHub-Login: coolshaurya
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

nitpick 😄: gui should be uppercase "GUI"
