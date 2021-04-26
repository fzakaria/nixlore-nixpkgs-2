From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 0.3.25 -> 0.3.26
Date: Mon, 26 Apr 2021 16:07:13 +0000
Message-ID: <120748.rc620440723@nixpkgs.nixlore.dev>
In-Reply-To: <120748.patch.2e26b48f1cbb@nixpkgs.nixlore.dev>
References: <120748@nixpkgs.nixlore.dev> <120748.patch.2e26b48f1cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120748#discussion_r620440723
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/README.md b/nixos/modules/services/desktops/pipewire/README.md
> @@ -1,6 +1,6 @@
>  # Updating
>  
>  1. Update the version & hash in pkgs/development/libraries/pipewire/default.nix
> -2. run `nix build -f /path/to/nixpkgs/checkout pipewire pipewire.mediaSession`

This was probably an accidental deletion? The mediaSession output contains the config templates for the session manager.
