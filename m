From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_13: drop
Date: Wed, 29 Sep 2021 11:14:37 +0000
Message-ID: <139665.c930080703@nixpkgs.nixlore.dev>
In-Reply-To: <139665@nixpkgs.nixlore.dev>
References: <139665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139665#issuecomment-930080703
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-139665-to-release-21.05 origin/release-21.05
cd .worktree/backport-139665-to-release-21.05
git checkout -b backport-139665-to-release-21.05
ancref=$(git merge-base 99a1d8ef57edd53b5bf957aa1e9d2898bc987f4d 01eb8ec98a52c1e7317fd62f5bc58db30951e716)
git cherry-pick -x $ancref..01eb8ec98a52c1e7317fd62f5bc58db30951e716
```
