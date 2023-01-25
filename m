From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Wed, 25 Jan 2023 10:51:08 +0000
Message-ID: <192197.c1403422176@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1403422176
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann has [documented](https://code.tvl.fyi/commit/tvix/docs/value-pointer-equality.md?id=094f07ad9ab1d8afb44f1e98bca639c5a1fdd0e9) the full extent of how crazy it is

Jesus. 🤯

> would you be willing to review the result

Willing, sure. Capable, we'll see.

> Handling `isStatic` is the _only_ justification for functions in `meta.platforms`.

How about the stuff in `lib.systems.inspect.predicates`? Do they all map to `patterns` cleanly?
