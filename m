From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Sun, 23 Jul 2023 17:17:20 +0000
Message-ID: <242397.rc1271482902@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1271482902
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,90 @@
> [...]
> +# https://github.com/NixOS/nixpkgs/pull/197046
> +# https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624227485
> +# https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
> +
> +readonly zigDefaultFlagsArray=("-Drelease-safe=true" "-Dcpu=baseline")
> +
> +function zigSetGlobalCacheDir {
> +

```suggestion
```
