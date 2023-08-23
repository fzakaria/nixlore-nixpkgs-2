From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Wed, 23 Aug 2023 17:37:54 +0000
Message-ID: <250344.rc1303343494@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1303179576@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1303179576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1303343494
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

I think putting a specific duration on «wait for some maintainer reaction» is good, and everything further is reliant on judgement calls that are hard to predefine. We don't ask to definitely merge once there is a single maintainer approval, after all!
