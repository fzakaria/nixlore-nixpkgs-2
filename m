From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Bind to localhost by default
Date: Mon, 29 Aug 2022 20:07:53 +0000
Message-ID: <188644.rc957749748@nixpkgs.nixlore.dev>
In-Reply-To: <188644@nixpkgs.nixlore.dev>
References: <188644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188644#discussion_r957749748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -143,6 +143,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>    `python3.pkgs.influxgraph` packages, have been removed due to lack of upstream
>    maintenance.
>  
> +- The `services.vaultwarden.config` NixOS option default value was changed to make Vaultwarden listen only localhost, following the [secure default for most NixOS services](https://github.com/NixOS/nixpkgs/issues/100192).

```suggestion
- The `services.vaultwarden.config` option default value was changed to make Vaultwarden only listen on localhost, following the [secure defaults for most NixOS services](https://github.com/NixOS/nixpkgs/issues/100192).
```
