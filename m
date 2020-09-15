From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:08:39 +0000
Message-ID: <98044.rc488744885@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488732792@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488732792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488744885
X-GitHub-Login: ryantm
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

Upstream has a specific badge about "do not theme"; I'm not sure if that affects this.
