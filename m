From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 26 Jan 2021 17:21:05 +0000
Message-ID: <103288.rc564689981@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc564599229@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc564599229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r564689981
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/default.nix b/pkgs/applications/graphics/glimpse/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +  PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_MODULEDIR = "${librsvg}/${gdk-pixbuf.moduleDir}";
> +
> +  preConfigure = ''
> +    # The check runs before glib-networking is registered
> +    export GIO_EXTRA_MODULES="${glib-networking}/lib/gio/modules:$GIO_EXTRA_MODULES"
> +
> +    ./autogen.sh
> +  '';

:+1: Included that.
