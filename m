From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-loki,promtail: 2.7.4 -> 2.8.0, remove buildGoModule pin, add myself as maintainer
Date: Sat, 08 Apr 2023 21:14:59 +0000
Message-ID: <223757.rc1161158984@nixpkgs.nixlore.dev>
In-Reply-To: <223757.rc1154957960@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev> <223757.rc1154957960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757#discussion_r1161158984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -54,7 +54,7 @@ buildGoModule rec {
>      description = "Like Prometheus, but for logs";
>      license = with licenses; [ agpl3Only asl20 ];
>      homepage = "https://grafana.com/oss/loki/";
> -    maintainers = with maintainers; [ willibutz globin mmahut ];
> +    maintainers = with maintainers; [ willibutz globin mmahut indeednotjames ];
>      platforms = platforms.unix;

> Upstream officially supports freebsd as target, and I see no reason why nixpkgs should drop it.

Our go does not support freebsd. If that supports freebsd it will be automatically added to here
