From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 2.2.1 -> 2.3.0
Date: Sat, 07 Aug 2021 13:48:16 +0000
Message-ID: <133011.rc684635198@nixpkgs.nixlore.dev>
In-Reply-To: <133011.patch.f32bf28db2cc@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev> <133011.patch.f32bf28db2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011#discussion_r684635198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -47,7 +47,7 @@ buildGoModule rec {
>  
>    meta = with lib; {
>      description = "Like Prometheus, but for logs";
> -    license = licenses.asl20;
> +    license = licenses.agpl3Only;

```suggestion
    license = with licenses; [ 
      asl20
      agpl3Only
    ];
```

https://github.com/grafana/loki/blob/main/LICENSING.md
