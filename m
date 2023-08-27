From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Sun, 27 Aug 2023 18:25:23 +0000
Message-ID: <250344.rc1306704400@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1306700884@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1306700884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306704400
X-GitHub-Login: RaitoBezarius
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

Can you please be clearer about what you mean by this? e.g. Python committers merging bump < 1week because we want to keep up-to-date packages? I do not see why a 1-week wait could not be honored.

It would just create a 1-week lag, which is not a big deal IMHO.
