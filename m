From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 20:19:11 +0000
Message-ID: <231065.rc1369223828@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368990033@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368990033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1369223828
X-GitHub-Login: yu-re-ka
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

Added `services.fastnetmon-advanced.traffic_db.settings` where these defaults can be changed
