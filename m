From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-02-15
Date: Sat, 18 Feb 2023 13:53:58 +0000
Message-ID: <216499.c1435674217@nixpkgs.nixlore.dev>
In-Reply-To: <216499@nixpkgs.nixlore.dev>
References: <216499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216499#issuecomment-1435674217
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mass breakages (will be edited in future):
> 
>     * [ ]  `python3Packages.aiohttp` fail tests
>       On `*-linux` at least.  [aarch64 log](https://hydra.nixos.org/log/sgg5yj8nlyy46qghd03ysymnm7473pwl-python3.10-aiohttp-3.8.3.drv); I did x86_64 locally with the same three tests reported.
> 
>     * [ ]  `libdeflate` on `x86_64-darwin` (only)
>       [libdeflate: 1.8 -> 1.17 #216181 (comment)](https://github.com/NixOS/nixpkgs/pull/216181#issuecomment-1435510711)
> 
>     * [ ]  `ruby_3_0` on `*-darwin` (only)
>       [aarch64](https://hydra.nixos.org/build/209780455), same for x86_64 locally.

@dotlambda  The build of `python3Packages.aiohttp`fails after the `dnspython` upgrade. I haven't been able to figure out why, though
