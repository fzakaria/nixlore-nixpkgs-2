From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.mautrix: 0.18.9 -> 0.19.3
Date: Sat, 05 Aug 2023 06:04:36 +0000
Message-ID: <213717.rc1284975876@nixpkgs.nixlore.dev>
In-Reply-To: <213717.rc1284502734@nixpkgs.nixlore.dev>
References: <213717@nixpkgs.nixlore.dev> <213717.rc1284502734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213717#discussion_r1284975876
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -1,40 +1,67 @@
> [...]
>      aiohttp
> +    attrs
> +    yarl
> +  ];
>  
> -    # defined in optional-requirements.txt
> -    sqlalchemy
> -    aiosqlite

Just followed the upstream `setup.py`, see https://github.com/mautrix/python/blob/master/setup.py
