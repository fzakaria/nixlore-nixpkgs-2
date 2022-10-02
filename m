From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.10.3 -> 1.11.0; libretro: unstable-2022-04-21 -> unstable-2022-10-01
Date: Sun, 02 Oct 2022 20:54:51 +0000
Message-ID: <193939.c1264731154@nixpkgs.nixlore.dev>
In-Reply-To: <193939@nixpkgs.nixlore.dev>
References: <193939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193939#issuecomment-1264731154
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 193939` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages failed to build:
> 
>     * libretro.mame2010
> 
>     * libretro.mame2016
> 
>     * retroarchFull
> 
> 
> 88 packages built:

This doesn't look good, I will disable parallel building for mame2010 and mame2016 them.
