From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: init at 0.1
Date: Tue, 09 Feb 2021 14:30:40 +0000
Message-ID: <112509.rc572930821@nixpkgs.nixlore.dev>
In-Reply-To: <112509.rc572849012@nixpkgs.nixlore.dev>
References: <112509@nixpkgs.nixlore.dev> <112509.rc572849012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112509#discussion_r572930821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    libxkbcommon
> +    wayland
> +    wayland-protocols
> +    wlroots
> +  ] ++ lib.optionals enable-xwayland [ xwayland libX11 ];
> +
> +  # Allow users to set their own list of patches
> +  inherit patches;

I am not a fan of that practice. Not sure what the best way is here.
