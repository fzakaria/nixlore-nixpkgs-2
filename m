From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Fri, 16 Sep 2022 09:25:34 +0000
Message-ID: <191201.rc972829065@nixpkgs.nixlore.dev>
In-Reply-To: <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev> <191201.patch.d5bcbfe7149d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r972829065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/postgrest.nix b/nixos/modules/services/networking/postgrest.nix
> @@ -0,0 +1,103 @@
> [...]
> +      default = config.services.postgresql.port;
> +      example = "5432";
> +      description = ''
> +        Port for the database.
> +      '';
> +    };
> +    port = mkOption {
> +      type = types.int;

```suggestion
      type = types.port;
```
