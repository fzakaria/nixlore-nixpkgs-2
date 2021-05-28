From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add option to remove gnome-panel, auto-generate wmName
Date: Fri, 28 May 2021 07:32:01 +0000
Message-ID: <113957.rc641333149@nixpkgs.nixlore.dev>
In-Reply-To: <113957.patch.424cd7d999bb@nixpkgs.nixlore.dev>
References: <113957@nixpkgs.nixlore.dev> <113957.patch.424cd7d999bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113957#discussion_r641333149
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -216,20 +216,26 @@ in
> [...]
> +                visible = false;
> +                default = null;
>                };
>  
>                wmLabel = mkOption {
>                  type = types.str;
> -                description = "The pretty name of the window manager to use.";
> +                description = "The display name of the window manager to show in the session.";

What do you mean “in the session”? Will not that just be visible in the display manager?
