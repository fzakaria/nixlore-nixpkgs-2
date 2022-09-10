From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud23: 23.0.8 -> 23.0.9, nextcloud24: 24.0.4 -> 24.0.5
Date: Sat, 10 Sep 2022 17:46:03 +0000
Message-ID: <190646.rc967683256@nixpkgs.nixlore.dev>
In-Reply-To: <190646.patch.f72099e0cdcd@nixpkgs.nixlore.dev>
References: <190646@nixpkgs.nixlore.dev> <190646.patch.f72099e0cdcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190646#discussion_r967683256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -47,9 +47,7 @@ in {
>          };
>        };
>  
> -      services.redis = {
> -        enable = true;
> -      };
> +      services.redis.servers."".enable = true;

Should we name this?

```suggestion
      services.redis.servers."nextcloud".enable = true;
```
