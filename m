From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Mon, 17 May 2021 16:04:17 +0000
Message-ID: <123180.rc633663731@nixpkgs.nixlore.dev>
In-Reply-To: <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.patch.a75e32a0d077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r633663731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,105 @@
> [...]
> +      installPhase = ''
> +        mkdir -p $out/bin
> +        install -m755 zod_launcher $out/bin
> +      '';
> +  };
> +  zod_assets = runCommandLocal "${name}-assets" {} ''
> +    mkdir -p $out/usr/lib/commander-zod
> +    mkdir -p $out/usr/lib/commander-zod/blank_maps

```suggestion
    mkdir -p $out/usr/lib/commander-zod{,blank_maps}
```
