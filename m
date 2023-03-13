From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: 2.41.0 -> 2.42.0, split outputs, other cleanups
Date: Mon, 13 Mar 2023 20:40:05 +0000
Message-ID: <220461.rc1134590654@nixpkgs.nixlore.dev>
In-Reply-To: <220461.rc1134300014@nixpkgs.nixlore.dev>
References: <220461@nixpkgs.nixlore.dev> <220461.rc1134300014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220461#discussion_r1134590654
X-GitHub-Login: SuperSandro2000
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

I looked at the commit history and looked who roughly did not commit something in ~1 year. Since the update is out for 6 weeks and no one started the rather trivial update, I thought I remove some inactive maintainers so that we are honest to ourselves.
