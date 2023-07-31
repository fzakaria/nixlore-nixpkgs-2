From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:18:22 +0000
Message-ID: <245368.rc1279887613@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279887613
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> [...]
> +
> +## Tier 1 {#platform-support-tier-1}
> +
> +These platforms receive the highest level of support, meaning that every
> +platform-compatible package in Nixpkgs must successfully build in the Hydra and OfBorg CIs.
> +**TODO**: this seems to not be entirely true for Hydra, but true for OfBorg.
> +
> +- `x86_64-linux`, `gcc` + `glibc`

```suggestion
- `x86_64-linux-gnu` using `gcc`
```
