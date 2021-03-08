From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-sanic: 1.6.2 -> 1.7.0
Date: Mon, 08 Mar 2021 22:23:34 +0000
Message-ID: <114604.rc589791884@nixpkgs.nixlore.dev>
In-Reply-To: <114604.rc584205514@nixpkgs.nixlore.dev>
References: <114604@nixpkgs.nixlore.dev> <114604.rc584205514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114604#discussion_r589791884
X-GitHub-Login: fabaff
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

At first glance it looks like it works but I didn't check the content of the packages.
