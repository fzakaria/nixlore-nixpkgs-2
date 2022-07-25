From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Mon, 25 Jul 2022 21:05:08 +0000
Message-ID: <182862.rc929298595@nixpkgs.nixlore.dev>
In-Reply-To: <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929298595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    gtk4
> +    gtksourceview5
> +    libadwaita
> +    libsecret
> +    openssl
> +    pipewire
> +    libshumate
> +    gobject-introspection

This should not be needed.
