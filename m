From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua/liblpeg: init at 1.0.2-1
Date: Sun, 24 Sep 2023 21:21:29 +0000
Message-ID: <257003.rc1335247108@nixpkgs.nixlore.dev>
In-Reply-To: <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev> <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003#discussion_r1335247108
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -36,6 +36,7 @@
>  , postgresql
>  , readline
>  , sqlite
> +, symlinkJoin

This appears to be unused?

```suggestion
```
