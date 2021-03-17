From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 17 Mar 2021 15:26:23 +0000
Message-ID: <116544.c801175205@nixpkgs.nixlore.dev>
In-Reply-To: <116544@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#issuecomment-801175205
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 What's the recommended way to fetch multiple commits from a PR that hasn't been merged yet? (Hjdskes/cage#174)

I think that's unfortunately a bit of a problem without a good solution (PRs are mutable so we cannot use them directly and even fetching the commits before they're merged is far from ideal as they could disappear / become GCed, e.g. if the PR branch will be rebased).

For past wlroots updates I've kindly pinged the maintainers to e.g. merge such PRs. If that doesn't work it's probably best to keep wlroots 1.12 in Nixpkgs for some time (we're already doing this with some other packages).
