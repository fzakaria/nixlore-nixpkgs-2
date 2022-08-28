From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: init at 2.0.1
Date: Sun, 28 Aug 2022 12:37:33 +0000
Message-ID: <186055.rc956722126@nixpkgs.nixlore.dev>
In-Reply-To: <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
References: <186055@nixpkgs.nixlore.dev> <186055.patch.edc3ece6df8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186055#discussion_r956722126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "PREFIX="
> +  ];
> +
> +  meta = with lib; {
> +    description = "GTK-based lockscreen for Wayland";
> +    longDescription = ''
> +      Important note: for gtklock to work you need to set "security.pam.services.gtklock = {};" manually.
> +    ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix

Why not do a nixos module for this?
