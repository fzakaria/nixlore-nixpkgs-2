From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Wed, 26 Apr 2023 20:25:17 +0000
Message-ID: <226519.rc1178359788@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1178359788
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fprintd.nix b/pkgs/applications/window-managers/sway/lock-fprintd.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Screen locker for Wayland";
> +    longDescription = ''
> +      swaylock is a screen locking utility for Wayland compositors.
> +      Important note: If you don't use the Sway module (programs.sway.enable)
> +      you need to set "security.pam.services.swaylock = {};" manually.

We should probably mention that it is like swaylock but with fingerprint support via fprintd. Or even better: A fork of swaylock with fingerprint support via fprintd.

Maybe something like this (based on the GitHub description?:
> swaylock-fprintd is a fork of swaylock, a screen locking utility for Wayland compositors, with fingerprint support via fprintd. It is compatible with any Wayland compositor which implements the ext-session-lock-v1 Wayland protocol.
