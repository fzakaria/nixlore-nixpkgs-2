From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-epub-thumbnailer: init at 1.7
Date: Mon, 16 Jan 2023 20:23:29 +0000
Message-ID: <211138.rc1071560477@nixpkgs.nixlore.dev>
In-Reply-To: <211138.rc1071556691@nixpkgs.nixlore.dev>
References: <211138@nixpkgs.nixlore.dev> <211138.rc1071556691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211138#discussion_r1071560477
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix b/pkgs/desktops/gnome/misc/gnome-epub-thumbnailer/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    gdk-pixbuf
> +    glib-networking

`gio` is found without this dependency. removed
