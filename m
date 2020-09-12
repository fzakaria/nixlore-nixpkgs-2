From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Sat, 12 Sep 2020 19:08:10 +0000
Message-ID: <97372.rc487438988@nixpkgs.nixlore.dev>
In-Reply-To: <97372@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r487438988
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/timescale-prometheus.nix b/nixos/tests/timescale-prometheus.nix
> @@ -0,0 +1,155 @@
> [...]
> +#   -tput-report int
> +#     	interval in seconds at which throughput should be reported [TS_PROM_TPUT_REPORT]
> +#   -web-cors-origin string
> +#     	Regex for CORS origin. It is fully anchored. Example: 'https?://(domain1|domain2)\.com' [TS_PROM_WEB_CORS_ORIGIN] (default ".*")
> +#   -web-listen-address string
> +#     	Address to listen on for web endpoints. [TS_PROM_WEB_LISTEN_ADDRESS] (default ":9201")
> +#   -web-telemetry-path string
> +#     	Address to listen on for web endpoints. [TS_PROM_WEB_TELEMETRY_PATH] (default "/metrics")

Here are the command line arguments.
I see no ability to specify a configuration file.

Thanks again for the review. In the meantime I did some more work.
