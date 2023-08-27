From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 22:48:29 +0000
Message-ID: <250344.rc1306739285@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1306700884@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1306700884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306739285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,63 @@
> [...]
> +package.
> +
> +We also allow other non-maintainer committers to merge changes to the package,
> +provided enough time and priority has been given to the maintainer.
> +
> +For most packages, we expect committers to wait at least a week before merging
> +changes not endorsed by a package maintainer (which may be themselves). This should leave enough time
> +for the maintainers to provide feedback.

The python ecosystem only ever carries one* specific version for each package, so we often have to touch many packages, to keep everything working. I would guess that only 10% of all 6000+ python packages have active maintainers, so bulk updates have become a requirement for a healthy package set. Ultimately this situation led to a few very active maintainers essentially co-maintaining most of the package set.

* yes, there are exceptions, but they're exactly that
