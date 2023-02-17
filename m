From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Fri, 17 Feb 2023 16:10:15 +0000
Message-ID: <216737.rc1110025662@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.7dc1d42ee1ce@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.7dc1d42ee1ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1110025662
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    libuuid
> +    libwnck
> +    mesa
> +    polkit
> +    sassc
> +    upower
> +  ];
> +

Check the `Exec`/`TryExec` lines in [`org.buddiesofbudgie.BudgieDesktopNmApplet.desktop`](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/main/src/session/budgie-desktop-nm-applet.desktop.in) and patch if necessary.
