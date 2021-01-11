From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 00:38:14 +0000
Message-ID: <108491.rc554648154@nixpkgs.nixlore.dev>
In-Reply-To: <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r554648154
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/fish.section.md b/doc/builders/packages/fish.section.md
> @@ -0,0 +1,49 @@
> [...]
> +using `buildFishPlugin` and running unit tests with the `fishtape` test runner.
> +
> +
> +## Fish wrapper {#sec-fish-wrapper}
> +
> +The `wrapFish` package is a wrapper around Fish which can be used to create
> +Fish shells initialised with some plugins as well as completions, functions and
> +configuration snippets sourced from the given paths. This provides a convenient

Just to stay consistent with the order used above (completions, conf, then functions).

```suggestion
Fish shells initialised with some plugins as well as completions, configuration snippets and
functions sourced from the given paths. This provides a convenient
```
