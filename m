From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwarf-fortress: customisation improvements and updates
Date: Thu, 17 Nov 2022 00:18:41 +0000
Message-ID: <201568.rc1024633988@nixpkgs.nixlore.dev>
In-Reply-To: <201568.patch.839fdd101c37@nixpkgs.nixlore.dev>
References: <201568@nixpkgs.nixlore.dev> <201568.patch.839fdd101c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201568#discussion_r1024633988
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/dfhack.in b/pkgs/games/dwarf-fortress/wrapper/dfhack.in
> @@ -2,8 +2,8 @@
>  
>  source @dfInit@
>  
> -for i in dfhack.init-example dfhack-config/default hack/* stonesense/*; do
> -  update_path "$i"
> +for i in *.init *.init-example dfhack-config/default dfhack-config/init hack/* stonesense/*; do

The location of the dfhack init scripts was changed from `*.init` to `dfhack-config/init/*` in 0.47.05-r7, so we support both.
