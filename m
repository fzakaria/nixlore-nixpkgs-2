From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput: Add tappingButtonMap option
Date: Sun, 04 Sep 2022 15:11:17 +0000
Message-ID: <189612.rc962329885@nixpkgs.nixlore.dev>
In-Reply-To: <189612.patch.9424bafd71a7@nixpkgs.nixlore.dev>
References: <189612@nixpkgs.nixlore.dev> <189612.patch.9424bafd71a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189612#discussion_r962329885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -156,6 +156,16 @@ let cfg = config.services.xserver.libinput;
> [...]
> +      tappingButtonMap = mkOption {
> +        type = types.nullOr (types.enum [ "lrm" "lmr" ]);
> +        default = null;
> +        description =
> +          ''
> +            Set   the   button   mapping   for   1/2/3-finger   taps  to  left/right/middle  or
> +            left/middle/right, respectively.
> +          '';

```suggestion
        description = ''
          Set the button mapping for 1/2/3-finger taps to left/right/middle or left/middle/right, respectively.
        '';
```
