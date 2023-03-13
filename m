From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 1.0.4
Date: Mon, 13 Mar 2023 13:55:28 +0000
Message-ID: <220964.rc1133988311@nixpkgs.nixlore.dev>
In-Reply-To: <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
References: <220964@nixpkgs.nixlore.dev> <220964.patch.f7986da98e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220964#discussion_r1133988311
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-inva7pYwOw3bXvFeKZ4aKSQ65iCat5HxM+NME8jN4/I=";
> +  };
> +
> +  cargoHash = "sha256-9eZwCOP4xQtFOieqVRBAdXZrXmzdnae6PexGJ/eCyYc=";
> +
> +  nativeBuildInputs = [ wrapGAppsHook4 pkg-config glib gdk-pixbuf ];
> +
> +  buildInputs = [ gtk4 pango vte-gtk4 ];

```suggestion
  buildInputs = [ gdk-pixbuf gtk4 pango vte-gtk4 ];
```
