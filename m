From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-loki,promtail: 2.7.4 -> 2.8.0, remove buildGoModule pin, add myself as maintainer
Date: Sat, 08 Apr 2023 21:15:14 +0000
Message-ID: <223757.rc1161159037@nixpkgs.nixlore.dev>
In-Reply-To: <223757.patch.cf0f78a24961@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev> <223757.patch.cf0f78a24961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757#discussion_r1161159037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -8,17 +8,17 @@
> [...]
> -  version = "2.7.4";
> +  version = "2.8.0";
>    pname = "grafana-loki";
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "grafana";
>      repo = "loki";

```suggestion
    owner = "grafana";
    repo = "loki";
    rev = "v${version}";
```
