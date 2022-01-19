From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipectl: 0.2.2 -> 0.3.0
Date: Wed, 19 Jan 2022 12:17:27 +0000
Message-ID: <155512.c1016411875@nixpkgs.nixlore.dev>
In-Reply-To: <155512@nixpkgs.nixlore.dev>
References: <155512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155512#issuecomment-1016411875
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-155512-to-release-21.11 origin/release-21.11
cd .worktree/backport-155512-to-release-21.11
git checkout -b backport-155512-to-release-21.11
ancref=$(git merge-base 95dfbf360c09df1556a312297a7b3605252a2227 b7012fbd1b54b6e7823bc80684ee263954327174)
git cherry-pick -x $ancref..b7012fbd1b54b6e7823bc80684ee263954327174
```
