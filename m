From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 11:52:14 +0000
Message-ID: <92936.rc453306712@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453306712
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/yubikey-agent.nix b/nixos/modules/services/security/yubikey-agent.nix
> @@ -0,0 +1,88 @@
> [...]
> +        pinentry binary will be provided to yubikey-agent by setting the PATH
> +        appropriately in the systemd service and thus overrides the pinentry
> +        option in the yubikey-agent package's default systemd unit.
> +        If not set at all, it'll pick an appropriate flavor depending on the
> +        system configuration (qt flavor for lxqt and plasma5, gtk2 for xfce
> +        4.12, gnome3 on all other systems with X enabled, ncurses otherwise).
> +      '';
> +      };

```suggestion
```
