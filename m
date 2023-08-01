From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Tue, 01 Aug 2023 12:36:12 +0000
Message-ID: <245368.rc1280567845@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1279889616@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1279889616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1280567845
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +- `aarch64-linux` — Android
> +- `armv{7,8}-linux` — Android
> +
> +## Tier 5 {#platform-support-tier-5}
> +
> +A small number of packages might build successfully on these platforms.
> +
> +- `x86_64-linux`, `gcc`+`glibc` — static

We do have something that claims to be static linking with glibc. I am not sure which of the, say, NSS things it ends up doing with dynamic linking, but it does seem to link statically some stuff? As there are packages that depend on `glibc.static`, I tried to describe this build configuration as a platform…
