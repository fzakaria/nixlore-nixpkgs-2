From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Mon, 12 Oct 2020 13:10:42 +0000
Message-ID: <100199.rc503285525@nixpkgs.nixlore.dev>
In-Reply-To: <100199.patch.99d511124620@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.patch.99d511124620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r503285525
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -125,13 +146,32 @@ in
> [...]
> +        # Enable CUPS to print documents.
> +        # services.printing.enable = true;
> +
> +        # Enable sound.
> +        # sound.enable = true;
> +        # hardware.pulseaudio.enable = true;
> +
> +        # Enable touchpad support (enabled default in most desktopManager).

```suggestion
        # Enable touchpad support (enabled by default in most desktopManager).
```
