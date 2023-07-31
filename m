From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:19:22 +0000
Message-ID: <245368.rc1279888308@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279888308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +CI, but it is expected that most of them will build successfully.
> +
> +- `i686-linux`, `gcc`+`glibc`
> +- `armv{6,7,8}*-linux`, `gcc`+`glibc`
> +- `armv{6,7,8}*-linux`, `gcc`+`glibc`, cross-compilation
> +- `aarch64-linux`, `gcc`+`glibc`, cross-compilation
> +- `mipsel-linux`, `gcc`+`glibc`
> +- `x86_64-linux`, `gcc`+`musl`

```suggestion
- `i686-linux-gnu`, `gcc`
- `armv{6,7,8}*-linux-gnu`, `gcc`
- `armv{6,7,8}*-linux-gnu`, `gcc`, cross-compilation
- `aarch64-linux-gnu`, `gcc`, cross-compilation
- `mipsel-linux-gnu`, `gcc`
- `x86_64-linux-musl`, `gcc`
```
