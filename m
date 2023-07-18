From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Tue, 18 Jul 2023 23:07:31 +0000
Message-ID: <242397.rc1267376295@nixpkgs.nixlore.dev>
In-Reply-To: <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.patch.8edba568c6df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1267376295
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,92 @@
> [...]
> +# https://github.com/ziglang/zig/issues/14281#issuecomment-1624220653
> +
> +readonly zigDefaultFlagsArray=("-Drelease-safe=true" "-Dcpu=baseline")
> +
> +function zigSetGlobalCacheDir {
> +
> +    ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
> +    export ZIG_GLOBAL_CACHE_DIR

```suggestion
    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
```
