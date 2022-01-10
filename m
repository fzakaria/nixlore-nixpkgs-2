From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avizo: unstable-2021-07-21 -> 1.1
Date: Mon, 10 Jan 2022 03:45:59 +0000
Message-ID: <154227.rc780879874@nixpkgs.nixlore.dev>
In-Reply-To: <154227.patch.1c7b2186e23d@nixpkgs.nixlore.dev>
References: <154227@nixpkgs.nixlore.dev> <154227.patch.1c7b2186e23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154227#discussion_r780879874
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avizo/default.nix b/pkgs/applications/misc/avizo/default.nix
> @@ -7,19 +7,25 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ meson ninja pkg-config vala gobject-introspection wrapGAppsHook ];
>  
>    buildInputs = [ dbus dbus-glib gdk-pixbuf glib gtk-layer-shell gtk3 librsvg ];
>  
> +  patches = [
> +    # Remove on next update

Maybe also add a link to `https://github.com/misterdanb/avizo/pull/30`?
