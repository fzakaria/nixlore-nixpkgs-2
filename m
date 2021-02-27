From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-sanic: 1.6.2 -> 1.7.0
Date: Sat, 27 Feb 2021 23:37:06 +0000
Message-ID: <114604.rc584205514@nixpkgs.nixlore.dev>
In-Reply-To: <114604.patch.d7397e50dc5c@nixpkgs.nixlore.dev>
References: <114604@nixpkgs.nixlore.dev> <114604.patch.d7397e50dc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114604#discussion_r584205514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-sanic/default.nix b/pkgs/development/python-modules/pytest-sanic/default.nix
> @@ -1,28 +1,33 @@
> [...]
>      aiohttp
>      async_generator
> +    httpx
> +    pytest
> +    websockets
>    ];
>  
>    # circular dependency on sanic

Maybe we can resolve this circular dependency by using a sanic without tests?
