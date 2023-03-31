From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-loki,promtail: 2.7.4 -> 2.8.0, remove buildGoModule pin, add myself as maintainer
Date: Fri, 31 Mar 2023 22:35:10 +0000
Message-ID: <223757.rc1154957960@nixpkgs.nixlore.dev>
In-Reply-To: <223757.patch.cf0f78a24961@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev> <223757.patch.cf0f78a24961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757#discussion_r1154957960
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

```suggestion
```
already set by buildGoModule
