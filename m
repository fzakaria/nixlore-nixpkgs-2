From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:52:09 +0000
Message-ID: <98044.rc488731922@nixpkgs.nixlore.dev>
In-Reply-To: <98044@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488731922
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    pkg-config
> +    wrapGAppsHook
> +    desktop-file-utils
> +    appstream-glib
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [

you need to add `gdk-pixbuf` https://gitlab.gnome.org/World/PasswordSafe/-/blob/3.99.2/passwordsafe/main_window.py#L3
