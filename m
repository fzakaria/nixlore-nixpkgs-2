From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flipperzero-udev-rules: init at 1.2.2; nixos/flipperzero: init
Date: Mon, 20 Feb 2023 13:52:30 +0000
Message-ID: <217142.rc1111986916@nixpkgs.nixlore.dev>
In-Reply-To: <217142.patch.ad29cfac5386@nixpkgs.nixlore.dev>
References: <217142@nixpkgs.nixlore.dev> <217142.patch.ad29cfac5386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217142#discussion_r1111986916
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/flipperzero.nix b/nixos/modules/hardware/flipperzero.nix
> @@ -0,0 +1,26 @@
> [...]
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Enables udev rules and software for Flipper Zero devices.
> +      '';
> +    };
> +  };

```suggestion
  options.hardware.flipperzero.enable = mkEnableOption (mdDoc "udev rules and software for Flipper Zero devices");
```
