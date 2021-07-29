From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] support installation of luarocks packages as vim plugins
Date: Thu, 29 Jul 2021 08:09:57 +0000
Message-ID: <131499.rc678924517@nixpkgs.nixlore.dev>
In-Reply-To: <131499.rc678266154@nixpkgs.nixlore.dev>
References: <131499@nixpkgs.nixlore.dev> <131499.rc678266154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131499#discussion_r678924517
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
> @@ -78,10 +79,11 @@ mpack,,,,,
> [...]
>  nvim-client,,,,,
>  penlight,,,,,
> +plenary.nvim,,,,lua5_1,
>  rapidjson,,,,,
>  readline,,,,,
>  say,,,,,
> -std__debug,std._debug,,,,
> +std-_debug,std._debug,,,,

what do you mean ? original package name is `std._debug` it gets renamed to `std-_debug`.
