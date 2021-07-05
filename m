From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mysqld-exporter: 0.12.1 -> 0.13.0
Date: Mon, 05 Jul 2021 00:52:18 +0000
Message-ID: <129287.rc663581986@nixpkgs.nixlore.dev>
In-Reply-To: <129287.patch.60396b1a6c64@nixpkgs.nixlore.dev>
References: <129287@nixpkgs.nixlore.dev> <129287.patch.60396b1a6c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129287#discussion_r663581986
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix b/pkgs/servers/monitoring/prometheus/mysqld-exporter.nix
> @@ -1,19 +1,22 @@
> [...]
> -    sha256 = "0nzbfzx4dzs3cagdid1fqddrqimgr8x6r8gmmxglrss05c8srgs8";
> +    sha256 = "05gb6p65a0ys356qnanwc40klz1izrib37rz5yzyg2ysvamlvmys";
>    };
>  
> +  vendorSha256 = "19785rfzlx8h0h8vmg0ghd40h3p4y6ikhgf8rd2qfj5f6qxfhrgv";
> +
> +  # skips tests with external dependencies, e.g. on mysqld
> +  checkFlags = [ "-short" ];

https://github.com/prometheus/mysqld_exporter/issues/493 for reference
