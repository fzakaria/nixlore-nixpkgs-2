From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 17:54:26 +0000
Message-ID: <250344.rc1306700884@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306700884
X-GitHub-Login: SuperSandro2000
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

That is not true for all subsystems. For example the python subsystem is regularly ignoring this on purpose to keep a healthy ecosystem. I am not sure how this alignes with this now.
