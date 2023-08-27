From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 23:31:18 +0000
Message-ID: <250344.rc1306746441@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1306700884@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1306700884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306746441
X-GitHub-Login: tjni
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

We definitely don't currently optimize for giving maintainers a chance to respond, because the (de facto) definition of maintainer for most Python packages has been: "I added the package, I might be interested in keeping it up to date, and I might be able to help answer some questions about it."
