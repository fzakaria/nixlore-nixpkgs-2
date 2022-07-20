From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vrising-server: init
Date: Wed, 20 Jul 2022 14:08:13 +0000
Message-ID: <182206.rc925654316@nixpkgs.nixlore.dev>
In-Reply-To: <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
References: <182206@nixpkgs.nixlore.dev> <182206.patch.123da99814ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182206#discussion_r925654316
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vrising-server.nix b/nixos/modules/services/games/vrising-server.nix
> @@ -0,0 +1,171 @@
> [...]
> +            BloodBoundEquipment = true;
> +            CanLootEnemyContainers = false;
> +            Death_DurabilityFactorLoss = 0.0;
> +            Death_DurabilityLossFactorAsResources = 0.0;
> +            AnnounceSiegeWeaponSpawn = false;
> +          }'';
> +        description = ''
> +          Game settings as defined in <link xlink:href="in https://cdn.stunlock.com/blog/2022/05/25083113/Game-Server-Settings.pdf">this file</link>.

```suggestion
          Game settings as defined in <link xlink:href="https://cdn.stunlock.com/blog/2022/05/25083113/Game-Server-Settings.pdf">this file</link>.
```
