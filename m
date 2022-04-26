From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prometheus: 2.30.3 -> 2.35.0
Date: Tue, 26 Apr 2022 20:33:27 +0000
Message-ID: <168706.rc859120126@nixpkgs.nixlore.dev>
In-Reply-To: <168706.patch.c6fae8bb0e34@nixpkgs.nixlore.dev>
References: <168706@nixpkgs.nixlore.dev> <168706.patch.c6fae8bb0e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168706#discussion_r859120126
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -30,131 +28,85 @@
> [...]
>      rev = "v${version}";
>      owner = "prometheus";
>      repo = "prometheus";
> -    sha256 = "1as6x5bsp7mxa4rp7jhyjlpcvzqm1zngnwvp73rc4rwhz8w8vm3k";
> +    sha256 = "sha256-h0uBs3xMKpRH3A1VG5xrhjXVAT7GL5L3UZWb3HJ2Fz4=";
>    };
>  
>    goPackagePath = "github.com/prometheus/prometheus";

I don't think this is required anymore.
