From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document interaction between `networking.useNetworkd` and `systemd.networkd.enable`
Date: Fri, 02 Dec 2022 14:48:38 +0000
Message-ID: <167871.rc1038217465@nixpkgs.nixlore.dev>
In-Reply-To: <167871.patch.2ae17515e08d@nixpkgs.nixlore.dev>
References: <167871@nixpkgs.nixlore.dev> <167871.patch.2ae17515e08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167871#discussion_r1038217465
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -928,6 +928,8 @@ let
>        type = types.bool;
>        description = lib.mdDoc ''
>          Whether to manage network configuration using {command}`systemd-network`.
> +
> +        This also enables <option>systemd.networkd.enable</option>.

```suggestion
        This also enables {option}`systemd.networkd.enable`.
```
