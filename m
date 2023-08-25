From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] maintainers: document expectations
Date: Fri, 25 Aug 2023 19:53:55 +0000
Message-ID: <250344.rc1306094473@nixpkgs.nixlore.dev>
In-Reply-To: <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev> <250344.patch.14d76e5ee44e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344#discussion_r1306094473
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -1,10 +1,63 @@
> [...]
> +### How to become a maintainer
> +
> +We encourage people who care about a package to assign themselves as a
> +maintainer. Commit access to the Nixpkgs repository is not required for that.
> +
> +In order to do so, add yourself to the
> +[`maintainer-list.nix`](./maintainer-list.nix), and then to the desired
> +package's `meta.maintainers` list, and send a PR with the changes.

While reviewing #250527, I noticed the advice for creating a separate commit for `maintainers` is neither documented in Contributing nor Maintainers files

https://github.com/NixOS/nixpkgs/pull/250527#issuecomment-1693276228

Should we include it here?
