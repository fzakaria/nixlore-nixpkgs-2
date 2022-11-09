From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Wed, 09 Nov 2022 08:19:34 +0000
Message-ID: <199150.rc1017588308@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1017588308
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -1159,52 +1166,50 @@ in {
> [...]
> -          Provisioning Grafana datasources with options has been deprecated.
> -          Use `services.grafana.provision.datasources.settings` or
> -          `services.grafana.provision.datasources.path` instead.
> -        '')
> -      (optional (
> -        builtins.isList cfg.provision.datasources && cfg.provision.dashboards != []
> +        Grafana passwords will be stored as plaintext in the Nix store!
> +        Use file/env provider or an env-var instead.

I think you were trying to say `Use file provider or an env provider with an env-var instead`?
