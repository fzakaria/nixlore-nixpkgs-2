From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:11:51 +0000
Message-ID: <245368.rc1279882823@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279882823
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +- `x86_64-linux`, `gcc`+`glibc` — `llvm` linker
> +
> +## Tier 6 {#platform-support-tier-6}
> +
> +These platforms are defined in Nixpkgs, but no packages are expected to build on them.
> +
> +- `wasm-wasi`
> +- `powerpc64le-linux`, `gcc`+`glibc`

```suggestion
```

The *entire NixOS installer* builds on `powerpc64le-linux`, and has built for almost a full year:

- https://github.com/NixOS/nixpkgs/pull/192672
