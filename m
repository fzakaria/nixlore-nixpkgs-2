From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 17:57:54 +0000
Message-ID: <122728.rc640846934@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640846934
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +This is the documentation for periodically merging the `haskell-updates` branch
> +into the `master` branch.  This workflow is performed by members in the
> +[@NixOS/haskell](https://github.com/orgs/NixOS/teams/haskell) team.
> +Each member of the team takes a two week period where they are in charge of
> +merging the `haskell-updates` branch into `master`.
> +
> +The goal of this workflow is to regularly merge the `haskell-updates` branch
> +into the `master` branch, while making sure there are no evaluation errors or

I'd clarify this: A broken package technically fails to evaluate. I guess the main properties are currently:

* No inacceptable regressions in terms of build failures (maintained, mergeable, ...)
* No non-broken package that fails to build (on x86_64-linux)

Might've missed something?
