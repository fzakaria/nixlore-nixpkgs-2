From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 22:09:22 +0000
Message-ID: <250344.rc1306730046@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1303179576@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1303179576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306730046
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,64 @@
> [...]
> +packages. Anybody (both bots and humans) can send PRs to bump or tweak the
> +package.
> +
> +We also allow other non-maintainer committers to merge changes to the package,
> +provided enough time and priority has been given to the maintainer.
> +
> +For most packages, we expect committers to wait at least a week before merging
> +changes not endorsed by a package maintainer (which may be themselves). This should leave enough time

(Actually, no, they are not, for _multiple_ reasons: they are hard to set up to get exactly the relevant notifications for this batch when you cut out some time to look at Nixpkgs, and most of them don't integrate well enough with browsing the pull request. 

On the other hand, an option for CI re-requesting reviews in case there is a check you want to let finish is useful in any case, and if it exists, maybe remind-me-in-a-week would be doable on top of that. 

So the need is real, but not decision changing for this PR.)
