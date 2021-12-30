From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 30 Dec 2021 16:06:35 +0000
Message-ID: <152724.rc776786303@nixpkgs.nixlore.dev>
In-Reply-To: <152724.patch.c318bf2ed8ef@nixpkgs.nixlore.dev>
References: <152724@nixpkgs.nixlore.dev> <152724.patch.c318bf2ed8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152724#discussion_r776786303
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
> @@ -101,6 +101,10 @@
>        "workspace-indicator@gnome-shell-extensions.gcampax.github.com",
>        "horizontal-workspace-indicator@tty2.io"
>      ],
> +    "lock-keys": [

I can't comment on unmodified files (GitHub, grrrr), but please move up the respective entry in `extensionRenames.nix`.
