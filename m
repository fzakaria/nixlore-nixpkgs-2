From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_rational: init at 0.0.2
Date: Wed, 26 May 2021 01:37:53 +0000
Message-ID: <124257.rc639342123@nixpkgs.nixlore.dev>
In-Reply-To: <124257.patch.6dc30e1a1070@nixpkgs.nixlore.dev>
References: <124257@nixpkgs.nixlore.dev> <124257.patch.6dc30e1a1070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124257#discussion_r639342123
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -603,6 +603,7 @@ mapAliases ({
>    cstore_fdw = postgresqlPackages.cstore_fdw;
>    pg_hll = postgresqlPackages.pg_hll;
>    pg_cron = postgresqlPackages.pg_cron;
> +  pg_rational = postgresqlPackages.pg_rational;

It's not necessary to add an alias to `postgresqlPackages` here.
```suggestion
```
Those `postgresqlPackages` aliases are kept only for backwards compatibility
