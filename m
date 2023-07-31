From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 15:08:27 +0000
Message-ID: <245368.rc1279449907@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1273410481@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1273410481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279449907
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,87 @@
> [...]
> +- `wasm-wasi`
> +- `powerpc64le-linux`, `gcc`+`glibc`
> +
> +## Tier 7 {#platform-support-tier-7}
> +
> +No current support, but previous support or clear path to add support.
> +
> +- `aarch64-darwin`

I'm inclined towards leaving this at the state it was when the RFC was accepted, since I don't have the resources to update the list on my own.

The RFC also requires documentation be kept up to date, so that could be the next step (and the task of the respective arch maintainers) once this is merged.
