From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Sun, 30 May 2021 05:22:47 +0000
Message-ID: <122728.rc642021195@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640846934@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640846934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r642021195
X-GitHub-Login: cdepillabout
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

I don't think this necessarily needs to be clarified in the overview here.

However, below there is a section called "Merge `haskell-updates` into `master`".  It explains that all Haskell packages that fail to build should be marked `broken`, as well mentioning the `maintained` and `mergeable` jobs.

I'm going to go ahead and merge this in, but if you want to clean up that section (or even this overview/introduction), please feel free to either leave a message here or just commit directly to `haskell-updates`.
