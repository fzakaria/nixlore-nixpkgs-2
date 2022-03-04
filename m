From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Fri, 04 Mar 2022 22:58:10 +0000
Message-ID: <149729.rc819971724@nixpkgs.nixlore.dev>
In-Reply-To: <149729.patch.834e7e8b73b8@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.patch.834e7e8b73b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r819971724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    atk
> +    gdk-pixbuf
> +    # Needed to detect namespaces
> +    gobject-introspection
> +    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })

Please move that to top-level.nix.
