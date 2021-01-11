From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 00:37:00 +0000
Message-ID: <108491.rc554648024@nixpkgs.nixlore.dev>
In-Reply-To: <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.patch.108fd69a8c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r554648024
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/fish.section.md b/doc/builders/packages/fish.section.md
> @@ -0,0 +1,49 @@
> [...]
> +`fishPlugins` scope and should be registered in
> +`pkgs/shells/fish/plugins/default.nix`.
> +
> +The `buildFishPlugin` utility function can be used to automatically copy Fish
> +scripts from `$src/{completions,conf,conf.d,functions}` to the standard vendor
> +installation paths. It also sets up the test environment so that the optional
> +`checkPhase` is executed in a Fish shell with the Fish functions and other
> +plugins specified in `checkFunctionPath` and `checkPlugins` respectively.

Can you explain the difference between these two, e.g. when should I use one or the other (or both)?
