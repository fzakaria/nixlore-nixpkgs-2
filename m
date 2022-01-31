From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Mon, 31 Jan 2022 18:36:17 +0000
Message-ID: <157555.rc795956343@nixpkgs.nixlore.dev>
In-Reply-To: <157555@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r795956343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix b/pkgs/desktops/gnome/extensions/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    gsettings-desktop-schemas
> +    gtk3
> +    python3
> +    python3.pkgs.pygobject3
> +    gobject-introspection
> +  ];
> +
> +  patches = [ ./hardcode-gsettings.patch ];

We prefer having `patches` after `src`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887 or https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md.
