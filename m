From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Tue, 25 Jul 2023 11:44:01 +0000
Message-ID: <245368.rc1273409416@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1273409416
X-GitHub-Login: asymmetric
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

Should these be tables?
