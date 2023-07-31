From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 16:09:51 +0000
Message-ID: <245368.rc1279542121@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1273409416@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1273409416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279542121
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,87 @@
> [...]
> +
> +## Tier 1 {#platform-support-tier-1}
> +
> +These platforms receive the highest level of support, meaning that every
> +platform-compatible package in Nixpkgs must successfully build in the Hydra and OfBorg CIs.
> +**TODO**: this seems to not be entirely true for Hydra, but true for OfBorg.
> +
> +- `x86_64-linux`, `gcc` + `glibc`

If we start with «copy what needs to be copied», let's keep RFC formatting. Then reformatting different parts of the text can be done at its own pace
