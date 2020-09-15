From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 14:53:17 +0000
Message-ID: <98044.rc488732792@nixpkgs.nixlore.dev>
In-Reply-To: <98044@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488732792
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    appstream-glib
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [
> +    gtk3
> +    glib
> +    gnome3.adwaita-icon-theme

gnome applications depending directly on `adwaita-icon-theme` is something we're avoiding because there are so many alternative icon themes, so they should be put in `systemPackages`
```suggestion
```
