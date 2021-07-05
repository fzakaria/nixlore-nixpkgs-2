From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added tappingDrag to libinput touchpad options
Date: Mon, 05 Jul 2021 18:55:12 +0000
Message-ID: <128851.rc664090985@nixpkgs.nixlore.dev>
In-Reply-To: <128851.patch.11eaa0ecc2a1@nixpkgs.nixlore.dev>
References: <128851@nixpkgs.nixlore.dev> <128851.patch.11eaa0ecc2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128851#discussion_r664090985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
> @@ -152,6 +152,17 @@ let cfg = config.services.xserver.libinput;
> [...]
> +        type = types.bool;
> +        default = true;
> +        description =
> +          ''
> +            Enables or disables drag during tapping behavior ("tap-and-drag"). When enabled, a tap
> +            followed by a finger held down causes a single button down only, all motions of that finger
> +            thus translate into dragging motion. Tap-and-drag requires option Tapping to be enabled.
> +          '';

```suggestion
        description = ''
          Enables or disables drag during tapping behavior ("tap-and-drag"). When enabled, a tap
          followed by a finger held down causes a single button down only, all motions of that finger
          thus translate into dragging motion. Tap-and-drag requires option Tapping to be enabled.
        '';
```
