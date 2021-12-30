From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-text-editor: init at 41.1
Date: Thu, 30 Dec 2021 17:39:57 +0000
Message-ID: <152739.rc776816166@nixpkgs.nixlore.dev>
In-Reply-To: <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
References: <152739@nixpkgs.nixlore.dev> <152739.patch.87b3239e9f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152739#discussion_r776816166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    enchant
> +    icu
> +    glib
> +    gsettings-desktop-schemas
> +    gtk4
> +    gtksourceview5
> +    libadwaita
> +    libxml2 # for xmllint

Would not xmllint be used at build time and therefore belong to `nativeBuildInputs`? See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md for more info.
