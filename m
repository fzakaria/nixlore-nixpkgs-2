From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Thu, 06 May 2021 14:18:29 +0000
Message-ID: <121925.rc627463327@nixpkgs.nixlore.dev>
In-Reply-To: <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev> <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#discussion_r627463327
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -87,20 +89,35 @@ in {
> [...]
> +          # dmenu replacements:
> +          bemenu rofi
> +          # Redshift
> +          gammastep wlsunset
> +          # Alternative terminals:
> +          foot termite
> +          # Backlight management:
> +          brightnessctl light

I guess it's highly debatable what to include here :o We could also leave this empty and maybe install `qt5.qtwayland` by default?
