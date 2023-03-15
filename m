From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: add support for reload
Date: Wed, 15 Mar 2023 09:38:56 +0000
Message-ID: <217536.rc1136776969@nixpkgs.nixlore.dev>
In-Reply-To: <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
References: <217536@nixpkgs.nixlore.dev> <217536.patch.27b7132e811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217536#discussion_r1136776969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -267,6 +276,22 @@ in
> [...]
> +      description = lib.mdDoc ''
> +        Reload Caddy when configuration file changes (instead of restart).
> +        The configuration file is exposed at {file}`/etc/${etcConfigFile}`.
> +
> +        Note that enabling this option requires the [admin API](https://caddyserver.com/docs/caddyfile/options#admin)
> +        to not be turned off.
> +
> +        If you enable this option, consider setting [`grace_period`](https://caddyserver.com/docs/caddyfile/options#grace-period)

We should do this by default
