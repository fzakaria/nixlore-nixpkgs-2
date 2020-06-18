From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-redis-exporter: init at 1.7.0
Date: Thu, 18 Jun 2020 09:13:51 +0000
Message-ID: <90662.rc442085378@nixpkgs.nixlore.dev>
In-Reply-To: <90662.rc442078934@nixpkgs.nixlore.dev>
References: <90662@nixpkgs.nixlore.dev> <90662.rc442078934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90662#discussion_r442085378
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/redis-exporter.nix b/pkgs/servers/monitoring/prometheus/redis-exporter.nix
> @@ -0,0 +1,32 @@
> [...]
> +       -X main.BuildVersion=${version}
> +       -X main.BuildCommitSha=unknown
> +       -X main.BuildDate=unknown
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Prometheus exporter for Redis metrics";
> +    homepage = "https://github.com/prometheus/consul_exporter";

It was indeed, sorry about that. Fixed. :)
