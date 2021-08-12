From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add javascript section
Date: Thu, 12 Aug 2021 08:39:49 +0000
Message-ID: <133593.rc687509043@nixpkgs.nixlore.dev>
In-Reply-To: <133593.patch.82790f411ca4@nixpkgs.nixlore.dev>
References: <133593@nixpkgs.nixlore.dev> <133593.patch.82790f411ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133593#discussion_r687509043
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -0,0 +1,113 @@
> [...]
> +- Some lock files contain particular version of a package that has been pulled off npm for some reason. In that case, you can recreate upstream lock (by removing the original and `npm install`, `yarn`, ...) and commit this to nixpkgs.
> +- The only tool that supports workspaces (a feature of npm that helps manage sub-directories with different package.json from a single top level package.json) is yarn2nix. If upstream has workspaces you should try yarn2nix.
> +
> +### Try to use upstream package.json
> +
> +Exceptions to this rule are
> +
> +- Sometimes some dependencies are assumed to global to the upstream repo. In that case you can add them manually to the upstream package.json (`yarn add xxx` or `npm install xxx`, ...). Dependencies that are installed locally can be executed with `npx` for cli tools. (e.g. `npx postcss ...`, this is how you can call those dependencies in the phases).

> Sometimes some dependencies are assumed to global to the upstream repo.

Not sure what this is trying to say? Maybe a typo?
