From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Thu, 06 Jul 2023 21:46:43 +0000
Message-ID: <241973.rc1254951550@nixpkgs.nixlore.dev>
In-Reply-To: <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.patch.24f6a70abfa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1254951550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -670,9 +685,64 @@ in {
> [...]
> +                  value of `services.matrix-synapse.settings.listeners` and configure that
> +                  listener as `services.matrix-synapse.settings.instance_map.main`.
> +                  If you set either of those options, make sure to configure a replication
> +                  listener yourself.
> +
> +                  It is also recommended to enable
> +                  `services.matrix-synapse.configureRedisLocally` as a redis server is required
> +                  for running workers.

```suggestion
                  For running workers a redis intance is required.
                  A local one can enabled with `services.matrix-synapse.configureRedisLocally`.
```
I would write the requirement first
