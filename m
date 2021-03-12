From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Fri, 12 Mar 2021 23:30:09 +0000
Message-ID: <108414.rc593506256@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc593497450@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc593497450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r593506256
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/default.nix b/pkgs/desktops/gnome-3/extensions/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      # Finally: build them
> +      (lib.mapAttrs (_: buildShellExtension))
> +    ];
> +
> +in rec {
> +  inherit buildShellExtension;
> +
> +  gnome36Extensions = produceExtensions "36";

Thanks
