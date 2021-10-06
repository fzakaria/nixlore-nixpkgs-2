From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] grafana: 7.5.10 -> 7.5.11, fix CVE-2021-39226
Date: Wed, 06 Oct 2021 20:13:19 +0000
Message-ID: <140748.rc723641666@nixpkgs.nixlore.dev>
In-Reply-To: <140748.rc723536185@nixpkgs.nixlore.dev>
References: <140748@nixpkgs.nixlore.dev> <140748.rc723536185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140748#discussion_r723641666
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -2,23 +2,23 @@
> [...]
> -    sha256 = "sha256-e+Nkw9TLQoJfJUSXEGvqqWJMcwjNoN0JoB/zfIPHxYw=";
> +    sha256 = "sha256-iwZeTzcXHbc3w7V53h14JAlGEJEW0mJqVtJ/2mj2DLo=";
>    };
>  
>    srcStatic = fetchurl {
>      url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
> -    sha256 = "sha256-xwbd5Qu+btRSqowXCVhmceOGiXiSHeBamJi0Tx79zsc=";
> +    sha256 = "sha256-MkTQztSNLelybJo71tXwjBtqCB1CZlQB4DP8SjHFfV0=";

Thanks for cross-checking, left a response in https://community.grafana.com/t/grafana-oss-8-0-6-tarball-checksum-does-not-always-match/50785/3.
