From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapFish: add fish shell wrapper package
Date: Mon, 11 Jan 2021 02:44:20 +0000
Message-ID: <108491.rc554665887@nixpkgs.nixlore.dev>
In-Reply-To: <108491.rc554663486@nixpkgs.nixlore.dev>
References: <108491@nixpkgs.nixlore.dev> <108491.rc554663486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108491#discussion_r554665887
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/fish.section.md b/doc/builders/packages/fish.section.md
> @@ -0,0 +1,50 @@
> [...]
> +`fishPlugins` scope and should be registered in
> +`pkgs/shells/fish/plugins/default.nix`.
> +
> +The `buildFishPlugin` utility function can be used to automatically copy Fish
> +scripts from `$src/{completions,conf,conf.d,functions}` to the standard vendor
> +installation paths. It also sets up the test environment so that the optional
> +`checkPhase` is executed in a Fish shell with other already packaged plugins
> +and package-local Fish functions specified in `checkPlugins` and

OK, I think I understand now. Thanks.
