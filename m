From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: init at 0.3.7
Date: Wed, 02 Aug 2023 16:39:14 +0000
Message-ID: <246788.rc1282170313@nixpkgs.nixlore.dev>
In-Reply-To: <246788.patch.662712806f99@nixpkgs.nixlore.dev>
References: <246788@nixpkgs.nixlore.dev> <246788.patch.662712806f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246788#discussion_r1282170313
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, atk
> +, gdk-pixbuf
> +, gobject-introspection
> +, gtk-layer-shell
> +, gtk3
> +, pango
> +, python310Packages
> +, python3Packages

Use only one of them.
