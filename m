From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: 2.41.0 -> 2.42.0, split outputs, other cleanups
Date: Mon, 13 Mar 2023 16:48:27 +0000
Message-ID: <220461.rc1134300014@nixpkgs.nixlore.dev>
In-Reply-To: <220461.patch.ddd7321df044@nixpkgs.nixlore.dev>
References: <220461@nixpkgs.nixlore.dev> <220461.patch.ddd7321df044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220461#discussion_r1134300014
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -140,7 +126,6 @@ buildGoModule rec {
>      description = "Service monitoring system and time series database";
>      homepage = "https://prometheus.io";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ benley fpletz globin willibutz Frostman ];
> -    platforms = platforms.unix;
> +    maintainers = with maintainers; [ fpletz willibutz Frostman ];

Why remove those two maintainers in particular? Have you asked them if they want to be removed?
