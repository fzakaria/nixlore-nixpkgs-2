From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] support installation of luarocks packages as vim plugins
Date: Wed, 28 Jul 2021 12:46:07 +0000
Message-ID: <131499.rc678266154@nixpkgs.nixlore.dev>
In-Reply-To: <131499.patch.4d3f7fbc2883@nixpkgs.nixlore.dev>
References: <131499@nixpkgs.nixlore.dev> <131499.patch.4d3f7fbc2883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131499#discussion_r678266154
X-GitHub-Login: SuperSandro2000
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

normalization is not fully working.
