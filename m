From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Tue, 22 Aug 2023 13:25:27 +0000
Message-ID: <250344.rc1301646098@nixpkgs.nixlore.dev>
In-Reply-To: <250344.rc1299443711@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.rc1299443711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1301646098
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,49 @@
> [...]
> +
> +## Definition and role of the maintainer
> +
> +The main responsibility of a maintainer is to keep the packages they maintain
> +in a functioning state, and keep up with updates. In order to do that, they
> +are empowered to make decisions over the packages they maintain.
> +
> +By default, we expect committers to wait at least a week before merging

> Tiny version bumps and security updates could not be totally exception here, I don't have a strong opinion on that, I know that systemd security updates can lead to breakage, we had e2fs tooling's tiny version bumps breaking bootloaders (something something XFS), etc. It's a very hard problem in general.

Would it make sense to make an exception for security updates / fixes earlier if e.g. the security team is involved as reviewer?

Generally I think that case of e.g. important bugfixes (e.g. $bump fixes data loss on runtime) or security fixes it should be possible for a committer to decide on a case-by-case basis what's best. @RaitoBezarius has brought some great examples on why I doubt that it's possible to find a general rule for this.

Also, such a ruling would exclude all those cases where the sole motivation of a person not maintaining the package in question is e.g. "wants to have the latest version available, immediately".
