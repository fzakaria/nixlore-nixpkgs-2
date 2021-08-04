From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goocanvas3: init at 3.0.0
Date: Wed, 04 Aug 2021 14:50:18 +0000
Message-ID: <132556.rc682690939@nixpkgs.nixlore.dev>
In-Reply-To: <132556.rc682675883@nixpkgs.nixlore.dev>
References: <132556@nixpkgs.nixlore.dev> <132556.rc682675883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132556#discussion_r682690939
X-GitHub-Login: bobby285271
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

[I have no idea with this](https://github.com/NixOS/nixpkgs/pull/132556#issuecomment-892297840). 😔
