From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Tue, 08 Nov 2022 11:41:53 +0000
Message-ID: <200179.rc1016507008@nixpkgs.nixlore.dev>
In-Reply-To: <200179.patch.a1e435e0eee0@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev> <200179.patch.a1e435e0eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#discussion_r1016507008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    glib
> +    gobject-introspection
> +    graphene
> +    gtk4
> +    pango
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];

Normally we put nativeBuildInputs before buildInputs.
