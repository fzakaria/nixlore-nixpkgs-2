From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Mon, 05 Jul 2021 14:45:17 +0000
Message-ID: <121711.rc663984074@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r663984074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext.nix b/pkgs/applications/graphics/inkscape/extensions/textext.nix
> @@ -0,0 +1,75 @@
> [...]
> +    ./textext-placeholders.patch
> +  ];
> +
> +  propagatedBuildInputs = [
> +    # GTK is recommended, but I haven't looked into pkgs.pygobject3 yet
> +    # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
> +    python3.pkgs.tkinter
> +    texlive-combined

Propagating this probably will not do anything.
