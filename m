From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafanaPlugins.redis*: init
Date: Thu, 23 Mar 2023 18:31:26 +0000
Message-ID: <222519.rc1146654948@nixpkgs.nixlore.dev>
In-Reply-To: <222519.patch.8ae67494ca10@nixpkgs.nixlore.dev>
References: <222519@nixpkgs.nixlore.dev> <222519.patch.8ae67494ca10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222519#discussion_r1146654948
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-explorer-app/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +grafanaPlugin rec {
> +  pname = "redis-explorer-app";
> +  version = "2.1.1";
> +  zipHash = "sha256-t5L9XURNcswDbZWSmehs/JYU7NoEwhX1If7ghbi509g=";
> +  meta = with lib; {
> +    description = "Redis Explorer plugin for Grafana";
> +    license = licenses.mit;

asl20? https://github.com/RedisGrafana/grafana-redis-explorer/blob/master/LICENSE
