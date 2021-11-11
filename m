From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Staging cleanup
Date: Thu, 11 Nov 2021 10:24:46 +0000
Message-ID: <145405.rc747379156@nixpkgs.nixlore.dev>
In-Reply-To: <145405.patch.30b0eef08f87@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev> <145405.patch.30b0eef08f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405#discussion_r747379156
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
> @@ -1,87 +1,88 @@
> [...]
>      homepage = "https://cmake.org";
>      description = "Cross-Platform Makefile Generator";
> -    platforms = if useQt4 then qt4.meta.platforms else lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ xfix ];
> -    license = lib.licenses.bsd3;
> +    platforms = if useQt4 then qt4.meta.platforms else platforms.unix;
> +    maintainers = with maintainers; [ xfix ];
> +    licenselicenses.bsd3;

```suggestion
    license = lib.licenses.bsd3;
```
