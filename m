From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.vod: update to 1.29 and switch ffmpeg_3 to ffmpeg
Date: Mon, 18 Oct 2021 19:00:35 +0000
Message-ID: <142114.rc731229111@nixpkgs.nixlore.dev>
In-Reply-To: <142114.patch.955b1fc5fdf2@nixpkgs.nixlore.dev>
References: <142114@nixpkgs.nixlore.dev> <142114.patch.955b1fc5fdf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142114#discussion_r731229111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -509,10 +509,10 @@ in
> [...]
>        repo = "nginx-vod-module";
> -      rev = "e46079f51282d5a378e6911714b5f3a533bb7700";
> -      sha256 = "0pzzq4xcq7jg8mxwnz7srj1nczg9ajd1b8q58qlm03lny8nd2hr5";
> +      rev = "1.29";
> +      sha256 = "1z0ka0cwqbgh3fv2d5yva395sf90626rdzx7lyfrgs89gy4h9nrr";
>      };
> -    inputs = [ pkgs.ffmpeg_3 pkgs.fdk_aac pkgs.openssl pkgs.libxml2 pkgs.libiconv ];
> +    inputs = [ pkgs.ffmpeg pkgs.fdk_aac pkgs.openssl pkgs.libxml2 pkgs.libiconv ];

```suggestion
    inputs = with pkgs; [ ffmpeg fdk_aac openssl libxml2 libiconv ];
```
