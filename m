From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.21 -> 3.24
Date: Mon, 23 May 2022 00:54:04 +0000
Message-ID: <174016.c1134043945@nixpkgs.nixlore.dev>
In-Reply-To: <174016@nixpkgs.nixlore.dev>
References: <174016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174016#issuecomment-1134043945
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-174016-to-release-21.11 origin/release-21.11
cd .worktree/backport-174016-to-release-21.11
git checkout -b backport-174016-to-release-21.11
ancref=$(git merge-base 88d05579ad237f42bf76801ccf0bcaf82a753f4e f33ccd6ec992c9e6298462ef40c3f376d92250e9)
git cherry-pick -x $ancref..f33ccd6ec992c9e6298462ef40c3f376d92250e9
```
