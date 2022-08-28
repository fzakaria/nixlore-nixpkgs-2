From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sun, 28 Aug 2022 21:11:26 +0000
Message-ID: <188273.rc956782386@nixpkgs.nixlore.dev>
In-Reply-To: <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev> <188273.patch.849c40b5f507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#discussion_r956782386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -35,6 +35,38 @@ in
> [...]
>  
> +      isConfigMutable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = lib.mdDoc ''
> +          Whether to copy config to mutable folder instead of using one directly from the store.
> +          This will only copy config from NixOS configuration if file at `services.klipper.mutableConfigPath` doesn't exist.

```suggestion
          Whether to copy the config to a mutable directory instead of using the one directly from the nix store.
          This will only copy the config if the file at `services.klipper.mutableConfigPath` doesn't exist.
```
