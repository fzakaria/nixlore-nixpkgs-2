From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claper: init at 1.1.1
Date: Fri, 18 Nov 2022 05:34:36 +0000
Message-ID: <201607.rc1026042289@nixpkgs.nixlore.dev>
In-Reply-To: <201607.rc1025898600@nixpkgs.nixlore.dev>
References: <201607@nixpkgs.nixlore.dev> <201607.rc1025898600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201607#discussion_r1026042289
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/claper.nix b/nixos/modules/services/web-apps/claper.nix
> @@ -0,0 +1,133 @@
> [...]
> +            ];
> +
> +          environment = {
> +            DATABASE_URL = cfg.database.postgres.url;
> +            SECRET_KEY_BASE = cfg.secret_key_base;
> +            ENDPOINT_HOST = cfg.server.endpoint_host;
> +            ENDPOINT_PORT = cfg.server.endpoint_port;
> +            PORT = cfg.server.port;

I tried to use socket already but Claper requires an URL.
