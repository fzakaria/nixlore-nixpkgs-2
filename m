From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:00:48 +0000
Message-ID: <231065.rc1368990033@nixpkgs.nixlore.dev>
In-Reply-To: <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.patch.bf5f01ee527f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1368990033
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,193 @@
> [...]
> +      clickhouse_batch_delay = 1;
> +      traffic_db_host = "127.0.0.1";
> +      traffic_db_port = 8100;
> +      clickhouse_host = "127.0.0.1";
> +      clickhouse_port = 9000;
> +      clickhouse_user = "default";
> +      clickhouse_password = "";
> +    };

this should probably be a configuration option and have the current values as defaults so user scan easily change the settings
