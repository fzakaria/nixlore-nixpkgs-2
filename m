From: "JesusMtnez" <JesusMtnez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.4+k3s1 -> 1.22.2+k3s2
Date: Wed, 06 Oct 2021 07:52:49 +0000
Message-ID: <140712.rc722976403@nixpkgs.nixlore.dev>
In-Reply-To: <140712.rc722967120@nixpkgs.nixlore.dev>
References: <140712@nixpkgs.nixlore.dev> <140712.rc722967120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140712#discussion_r722976403
X-GitHub-Login: JesusMtnez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -43,12 +43,12 @@ with lib;
> [...]
>  
> -  traefikChartVersion = "9.18.2"; # taken from ./scripts/download at TRAEFIK_VERSION
> -  traefikChartSha256 = "sha256-9d7p0ngyMN27u4OPgz7yI14Zj9y36t9o/HMX5wyDpUI=";
> +  traefikChartVersion = "10.3.6"; # taken from ./scripts/download at TRAEFIK_VERSION
> +  traefikChartSha256 = "1qzshvvy1xiakvsa56h95q64si17an6pccimzjcd7sprq4lfdbry";
>  
>    k3sRootVersion = "0.9.1";       # taken from ./scripts/download at ROOT_VERSION
>    k3sRootSha256 = "sha256-qI84KYJKY/T6pqWZW9lOTq5NzZiu//v1zrMzUCiRTGQ=";

I have checked `k3s-root` releases and there isn't a new one.
