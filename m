From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 14:52:11 +0000
Message-ID: <228973.rc1262679447@nixpkgs.nixlore.dev>
In-Reply-To: <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.patch.f5738361a8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1262679447
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,322 @@
> [...]
> +    cp ${srcs."log.h"} source/src/log.h
> +
> +    cp ${srcs."hashtable.c"} source/src/hashtable.c
> +    cp ${srcs."hashtable.h"} source/src/hashtable.h
> +
> +    cp ${srcs."libdeflate.h"} source/src/../deps/libdeflate.h
> +
> +    cp ${bsresources} source/src/../bsresources.zip

```suggestion
    cp ${srcs."libdeflate.h"} source/deps/libdeflate.h

    cp ${bsresources} source/bsresources.zip
```
