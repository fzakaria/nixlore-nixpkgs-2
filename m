From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document interaction between `networking.useNetworkd` and `systemd.networkd.enable`
Date: Fri, 08 Apr 2022 18:12:53 +0000
Message-ID: <167871.rc846371508@nixpkgs.nixlore.dev>
In-Reply-To: <167871.patch.2ae17515e08d@nixpkgs.nixlore.dev>
References: <167871@nixpkgs.nixlore.dev> <167871.patch.2ae17515e08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167871#discussion_r846371508
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -843,6 +843,8 @@ let
>        type = types.bool;
>        description = ''
>          Whether to manage network configuration using <command>systemd-network</command>.
> +
> +        This also enables <option>systemd.networkd</option>.

```suggestion
        This also sets <option>systemd.networkd.enable</option>.
```
