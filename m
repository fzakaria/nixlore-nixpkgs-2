From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-postgres-exporter: add environment file
Date: Tue, 16 Mar 2021 20:24:35 +0000
Message-ID: <116373.rc595514649@nixpkgs.nixlore.dev>
In-Reply-To: <116373.patch.85d54396f528@nixpkgs.nixlore.dev>
References: <116373@nixpkgs.nixlore.dev> <116373.patch.85d54396f528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116373#discussion_r595514649
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix b/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix
> @@ -30,12 +30,49 @@ in
> [...]
> +
> +        <programlisting>
> +          # Content of the environment file
> +          DATA_SOURCE_NAME=postgresql://username:password@localhost:5432/postgres?sslmode=disable
> +        </programlisting>
> +
> +        Note that this file needs to be available on the host on which
> +        <literal>Prometheus</literal> is running.

```suggestion
        Note that this file needs to be available on the host on which
        this exporter is running.
```
Small copypasta leftover I guess :)

Looks good otherwise :+1:
