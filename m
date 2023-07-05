From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Wed, 05 Jul 2023 12:14:36 +0000
Message-ID: <241277.rc1253018469@nixpkgs.nixlore.dev>
In-Reply-To: <241277.r1514373858@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev> <241277.r1514373858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1253018469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ironbar/default.nix b/pkgs/applications/misc/ironbar/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    gappsWrapperArgs+=(
> +      # Thumbnailers
> +      --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
> +      --prefix XDG_DATA_DIRS : "${librsvg}/share"
> +      --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
> +      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
> +    )
> +  '';

Aren't those detected automatically?
