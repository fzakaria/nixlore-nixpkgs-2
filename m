From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-any-terminal: init at 0.2.15
Date: Wed, 02 Feb 2022 11:34:24 +0000
Message-ID: <157555.rc797515898@nixpkgs.nixlore.dev>
In-Reply-To: <157555.rc797512426@nixpkgs.nixlore.dev>
References: <157555@nixpkgs.nixlore.dev> <157555.rc797512426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157555#discussion_r797515898
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nautilus-open-any-terminal/default.nix b/pkgs/tools/misc/nautilus-open-any-terminal/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, dconf
> +, fetchFromGitHub
> +, glib
> +, gnome
> +, gobject-introspection
> +, gsettings-desktop-schemas
> +, gtk3
> +, python3

Why not drop `python3Packages`? That one is actually an alias.
