From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.21 -> 2.0.23
Date: Thu, 30 Jul 2020 21:08:53 +0000
Message-ID: <93670.rc463272418@nixpkgs.nixlore.dev>
In-Reply-To: <93670.patch.9f74a469515f@nixpkgs.nixlore.dev>
References: <93670@nixpkgs.nixlore.dev> <93670.patch.9f74a469515f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93670#discussion_r463272418
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
> @@ -1,17 +1,21 @@
> [...]
>      rev = version;
> -    sha256 = "0yhzmfs35jfc7vq26r9c14v4lnv8sxj3pv23r2cx2rfx47b1zmk7";
> +    sha256 = "0z9sycmzks2105qanxqzsdzzy9j59lqbdkwzvhvhzqdyfq6gg98l";
>    };
>  
> -  goPackagePath = "miniflux.app";
> +  vendorSha256 = "17rk1bfxd04gqqgxb8fvx5vv3f7h1yk7mlrizz9zzn5d316wwr73";
> +  goDeps = ./deps.nix;

This should not be necessary with `buildGoModule`
```suggestion
```
