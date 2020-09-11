From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promscale: init
Date: Fri, 11 Sep 2020 11:50:03 +0000
Message-ID: <97372.rc486993024@nixpkgs.nixlore.dev>
In-Reply-To: <97372.r486727298@nixpkgs.nixlore.dev>
References: <97372@nixpkgs.nixlore.dev> <97372.r486727298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97372#discussion_r486993024
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/timescale-prometheus.nix b/nixos/tests/timescale-prometheus.nix
> @@ -0,0 +1,98 @@
> [...]
> +              '';
> +              enable = true;
> +              package = pkgs.postgresql_11;
> +              extraPlugins = with pkgs.postgresql11Packages; [ timescaledb ];
> +              settings = {
> +                shared_preload_libraries = "timescaledb";
> +              };
> +              ensureDatabases = [ "${db-name}" ];

Quoting not required.
