From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-displays: init at 0.3.7
Date: Wed, 02 Aug 2023 21:04:50 +0000
Message-ID: <246788.rc1282418070@nixpkgs.nixlore.dev>
In-Reply-To: <246788.rc1282411351@nixpkgs.nixlore.dev>
References: <246788@nixpkgs.nixlore.dev> <246788.rc1282411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246788#discussion_r1282418070
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nwg-displays/default.nix b/pkgs/applications/misc/nwg-displays/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = [
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = [
> +    atk
> +    gdk-pixbuf
> +    gtk-layer-shell

Ooooh it gdk and gtk.... Sorry man, I need some sleep 😴
