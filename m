From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayfx: Add swayfx-wrapped
Date: Fri, 03 Nov 2023 00:38:17 +0000
Message-ID: <234243.rc1380929556@nixpkgs.nixlore.dev>
In-Reply-To: <234243.patch.29f0a3a5afa4@nixpkgs.nixlore.dev>
References: <234243@nixpkgs.nixlore.dev> <234243.patch.29f0a3a5afa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234243#discussion_r1380929556
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/fx.nix b/pkgs/applications/window-managers/sway/fx.nix
> @@ -1,9 +1,21 @@
> [...]
> +, # Used by the NixOS module:
> +  isNixOS ? false
> +, enableXWayland ? true
> +, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd
> +, systemd
> +, dbusSupport ? true
> +, trayEnabled ? systemdSupport && dbusSupport
> +,

```suggestion
```
