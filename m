From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Sun, 04 Sep 2022 15:29:08 +0000
Message-ID: <189176.rc962332283@nixpkgs.nixlore.dev>
In-Reply-To: <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev> <189176.patch.eb49174f7b3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#discussion_r962332283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -137,6 +137,32 @@ let
> [...]
>          '';
>        };
> +
> +      fwMark = mkOption {
> +        default = null;
> +        type = with types; nullOr string;
> +        example = "0x6e6978";
> +        description = lib.mdDoc ''Mark all wireguard packets originating from

```suggestion
        description = lib.mdDoc ''
          Mark all wireguard packets originating from
```
