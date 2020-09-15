From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:51:12 +0000
Message-ID: <98044.rc488731191@nixpkgs.nixlore.dev>
In-Reply-To: <98044@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488731191
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gtk3
> +    glib
> +    gnome3.adwaita-icon-theme
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pygobject3
> +    libkeepass

I don't see `import libkeepass` anywhere in the source https://gitlab.gnome.org/search?utf8=%E2%9C%93&search=libkeepass&group_id=362&project_id=4356&scope=&search_code=true&snippets=false&repository_ref=3.99.2&nav_source=navbar

From looking at `meson.build` it only uses pykeepass.
