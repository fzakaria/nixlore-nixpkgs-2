From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: init at 3.0.0
Date: Thu, 05 Aug 2021 10:58:48 +0000
Message-ID: <132556.rc683349533@nixpkgs.nixlore.dev>
In-Reply-To: <132556.rc682675883@nixpkgs.nixlore.dev>
References: <132556@nixpkgs.nixlore.dev> <132556.rc682675883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132556#discussion_r683349533
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/goocanvas/3.x.nix b/pkgs/development/libraries/goocanvas/3.x.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_GIRDIR = "$(dev)/share/gir-1.0";
> +  PKG_CONFIG_GOBJECT_INTROSPECTION_1_0_TYPELIBDIR = "$(out)/lib/girepository-1.0";
> +
> +  meta = with lib; {
> +    description = "Canvas widget for GTK based on the the Cairo 2D library";
> +    homepage = "https://wiki.gnome.org/Projects/GooCanvas";
> +    license = licenses.lgpl2;

If you could add the links in a comment, it will be easier for anyone to check the status of the request after we merge this.
