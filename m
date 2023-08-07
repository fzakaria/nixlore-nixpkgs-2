From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: add option to build demo-clients
Date: Mon, 07 Aug 2023 20:49:52 +0000
Message-ID: <220425.c1668560222@nixpkgs.nixlore.dev>
In-Reply-To: <220425@nixpkgs.nixlore.dev>
References: <220425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220425#issuecomment-1668560222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-220425-to-release-23.05 origin/release-23.05
cd .worktree/backport-220425-to-release-23.05
git checkout -b backport-220425-to-release-23.05
ancref=$(git merge-base e6563876e2bb634ed07f37d757eadaa7c252212b 6b655779b6edc2262af62ca83e7318d56a33b37e)
git cherry-pick -x $ancref..6b655779b6edc2262af62ca83e7318d56a33b37e
```
