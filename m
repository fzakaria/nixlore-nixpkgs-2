From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 22:02:13 +0000
Message-ID: <250344.rc1306729242@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1306700884@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1306700884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306729242
X-GitHub-Login: 7c6f434c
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

> ignoring this on purpose to keep a healthy ecosystem

Can this be described as «python team considers selves as comaintainers of all the packages inside `python-packages.nix`»?

> It would just create a 1-week lag, which is not a big deal IMHO.

Adding a 1-week lag to a process that works without it needs a good justification why the process will start working better afterwards…
