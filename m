From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obfuscate: init at 0.0.4
Date: Mon, 14 Mar 2022 12:12:43 +0000
Message-ID: <162664.rc825881118@nixpkgs.nixlore.dev>
In-Reply-To: <162664.patch.fb3ef16f5277@nixpkgs.nixlore.dev>
References: <162664@nixpkgs.nixlore.dev> <162664.patch.fb3ef16f5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162664#discussion_r825881118
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gnome-obfuscate/default.nix b/pkgs/applications/graphics/gnome-obfuscate/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pkg-config
> +    gettext
> +    python3
> +    rustPlatform.rust.cargo
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.rustc
> +    wrapGAppsHook
> +    glib

Nit: can we sort these lists alphabetically?
