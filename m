From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Sun, 30 Oct 2022 22:20:35 +0000
Message-ID: <198314.rc1008935844@nixpkgs.nixlore.dev>
In-Reply-To: <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev> <198314.patch.c09fd120cc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#discussion_r1008935844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -689,6 +693,71 @@ in
> [...]
> +            useTempPath = mkOption {
> +              type = types.bool;
> +              default = false;
> +              example = true;
> +              description = lib.mdDoc ''
> +                Nginx first writes files that are destined for the cache to a temporary
> +                storage area, and the use_temp_path=off directive instructs Nginx to
> +                write them to the same directories where they will be cached. Recommend

```suggestion
                write them to the same directories where they will be cached. Recommended
```
