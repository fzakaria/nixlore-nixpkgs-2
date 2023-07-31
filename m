From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:20:28 +0000
Message-ID: <245368.rc1279889055@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279889055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +- `x86_64-mingw32`
> +- `i686-mingw32`
> +- `x86_64-linux`, `gcc`+`musl` — static
> +- `x86_64-linux`, `clang`+`glibc`
> +- `x86_64-linux`, `clang`+`glibc` — `llvm` linker
> +- `x86_64-linux` — Android
> +- `aarch64-linux` — Android
> +- `armv{7,8}-linux` — Android

```suggestion
- `x86_64-linux-android`
- `aarch64-linux-android`
- `armv{7,8}-linux-android`
```
