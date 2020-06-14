From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.03] Backport of nixpart0 fixes against glibc >= 2.28
Date: Sun, 14 Jun 2020 03:21:27 +0000
Message-ID: <90064.c643712156@nixpkgs.nixlore.dev>
In-Reply-To: <90064@nixpkgs.nixlore.dev>
References: <90064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90064#issuecomment-643712156
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to use `git cherry-pick -x` for the commits to record where they originated from (https://nixos.org/nixpkgs/manual/#submitting-changes-stable-release-branches)? Otherwise LGTM.

When writing that part of the manual back then, I was referring to *single* commits only and not merge commits (maybe that should have been made clear). If I'd were to merge this, I'd probably either just cherry-pick the merge commit or merge the branch with a note to the original merge, since cherry-picking with `-x` would (at least to me) indicate a *disjoint* set of commits.

However, if you insist I could re-do everything as cherry-picks as well.
