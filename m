From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:21:16 +0000
Message-ID: <245368.rc1279889616@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279889616
X-GitHub-Login: ghost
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

I'm not sure this is correct.  I don't think static linking is truly possible with `glibc`.
