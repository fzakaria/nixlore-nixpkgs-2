From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Sun, 13 Nov 2022 22:23:21 +0000
Message-ID: <201081.rc1020973743@nixpkgs.nixlore.dev>
In-Reply-To: <201081@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1020973743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusctl.nix b/nixos/modules/services/hardware/asusctl.nix
> @@ -0,0 +1,482 @@
> [...]
> +      enable = mkEnableOption (lib.mdDoc "Enable the asusctl service");
> +
> +      enableUserService = mkOption {
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Activate the asusd-user service.
> +        '';
> +        default = false;

```suggestion
        default = false;
        description = lib.mdDoc ''
          Activate the asusd-user service.
        '';
```
normally we put default before description
