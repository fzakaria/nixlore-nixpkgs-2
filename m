From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 01:39:59 +0000
Message-ID: <108491.rc554656032@nixpkgs.nixlore.dev>
In-Reply-To: <108491.rc554648024@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.rc554648024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r554656032
X-GitHub-Login: pacien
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

`checkPlugins` allows using other already packaged plugins while `checkFunctionPath` is used to load custom test functions that are local to the current package. I've clarified the paragraph and amended.
