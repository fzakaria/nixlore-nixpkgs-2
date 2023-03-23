From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafanaPlugins.redis*: init
Date: Thu, 23 Mar 2023 18:30:49 +0000
Message-ID: <222519.rc1146654217@nixpkgs.nixlore.dev>
In-Reply-To: <222519.patch.6c4f7960cda8@nixpkgs.nixlore.dev>
References: <222519@nixpkgs.nixlore.dev> <222519.patch.6c4f7960cda8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222519#discussion_r1146654217
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +grafanaPlugin rec {
> +  pname = "redis-app";
> +  version = "2.2.1";
> +  zipHash = "sha256-1ZzJaGhlM6CaTecj69aqJ9fqN7wYSsiDCMTRVkZJUb0=";
> +  meta = with lib; {
> +    description = "Redis Application plugin for Grafana";
> +    license = licenses.mit;

asl20?

https://github.com/RedisGrafana/grafana-redis-app/blob/master/LICENSE
