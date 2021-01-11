From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 00:34:53 +0000
Message-ID: <108491.rc554647691@nixpkgs.nixlore.dev>
In-Reply-To: <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r554647691
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/fish.section.md b/doc/builders/packages/fish.section.md
> @@ -0,0 +1,49 @@
> [...]
> +## Vendor Fish scripts {#sec-fish-vendor}
> +
> +Any package may ship its own Fish completions, configuration snippets, and
> +functions. Those should be installed to
> +`$out/share/fish/vendor_{completions,conf,functions}.d` respectively.
> +
> +When the `programs.fish.enable` and
> +`programs.fish.vendor.{completions,config,functions}.enable` options from the

Do we want to make this the same as the folder name (e.g. `programs.fish.vendor.conf.enable` rather than `programs.fish.vendor.config.enable`)?
