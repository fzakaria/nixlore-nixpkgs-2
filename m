From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 19:50:29 +0000
Message-ID: <244941.rc1272685308@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272685308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> +                # host = "/var/run/postgresql";
> +                dialect = "postgresql";
> +              };
> +            '';
> +            description = mdDoc ''
> +              Specify the configuration for sequelize.
> +              HedgeDoc supports `mysql`, `postgres`, `sqlite` and `mssql`.
> +              See [https://sequelize.readthedocs.io/en/v3/](https://sequelize.readthedocs.io/en/v3/)

```suggestion
              See <https://sequelize.readthedocs.io/en/v3/>
```
