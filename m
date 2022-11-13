From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 13 Nov 2022 22:24:34 +0000
Message-ID: <201081.rc1020973914@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1020973914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +
> +      ledModesConfig = mkOption {
> +        type = types.str;
> +        description = lib.mdDoc ''
> +          The content of /etc/asusd/asusd-ledmodes.toml.
> +        '';
> +        default = ''
> +          [[led_data]]

This default is way way to long and also If I would want to append one thing I would need to copy this all.
