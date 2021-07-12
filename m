From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charles: 4.6.1 -> 4.6.2
Date: Mon, 12 Jul 2021 01:47:33 +0000
Message-ID: <129863.rc667575379@nixpkgs.nixlore.dev>
In-Reply-To: <129863.patch.e69d32857ce5@nixpkgs.nixlore.dev>
References: <129863@nixpkgs.nixlore.dev> <129863.patch.e69d32857ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129863#discussion_r667575379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -49,16 +49,16 @@ let
> [...]
>          description = "Web Debugging Proxy";
>          homepage = "https://www.charlesproxy.com/";
> -        maintainers = [ maintainers.kalbasit ];
> -        license = lib.licenses.unfree;
> -        platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +        maintainers = with maintainers; [ kalbasit ];
> +        license = licenses.unfree;
> +        platforms = platforms.linux ++ platforms.darwin;

```suggestion
        platforms = platforms.unix;
```
