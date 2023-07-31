From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document Platform Support Tiers
Date: Mon, 31 Jul 2023 21:01:11 +0000
Message-ID: <245368.rc1279874734@nixpkgs.nixlore.dev>
In-Reply-To: <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
References: <245368@nixpkgs.nixlore.dev> <245368.patch.83db0cfcc114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245368#discussion_r1279874734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-support-tiers.chapter.md b/doc/stdenv/platform-support-tiers.chapter.md
> @@ -0,0 +1,88 @@
> +# Platform Support Tiers {#platform-support-tiers}
> +
> +In the context of Nixpkgs, a *platform* can mean a CPU architecture, a
> +[cross-compilation](#chap-cross) target or a C library option.

```suggestion
In the context of Nixpkgs, a *platform* means an attrset which typechecks against `lib.systems.parsed.types.parsedPlatform`.  This includes a CPU architecture, bitwidth, and endianness and may also include: an OS kernel, environment (also called "C library"), choice of compiler and linker, option to link statically, and other data.
```
