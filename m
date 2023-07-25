From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Tue, 25 Jul 2023 12:11:05 +0000
Message-ID: <245368.rc1273437849@nixpkgs.nixlore.dev>
In-Reply-To: <245368.rc1273410481@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.rc1273410481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1273437849
X-GitHub-Login: 7c6f434c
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

Yes, it looks like right now after all the work done, two macOS versions are mostly on par (although capacity issues at ofBorg make it questionable if `aarch64-linux` has tooling of «a bit better than T3» but not really «almost T2»). And upstream pretends that the latter is the continuation of the former in some sense.
