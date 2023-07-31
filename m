From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:14:22 +0000
Message-ID: <245368.rc1279884677@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279884677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +
> +- `aarch64-none`
> +- `avr`
> +- `arm-none`
> +- `i686-none`
> +- `x86_64-none`
> +- `powerpc-none`
> +- `powerpcle-none`

```suggestion
- `powerpc-none`
- `powerpcle-none`
- `powerpc64le-linux-gnu`
- `mips64el-linux-gnuabi64`
```

All elements of the NixOS installer currently build on `powerpc64le-linux-gnu` and `mips64el-linux-gnuabi64`.

For `mips64el`, the PR to allow building the installer image itself has not yet merged, but all of its dependencies have:

- https://github.com/NixOS/nixpkgs/pull/194153
