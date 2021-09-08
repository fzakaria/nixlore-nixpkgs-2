From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.59.1 -> 1.60.0
Date: Wed, 08 Sep 2021 16:04:47 +0000
Message-ID: <136542.c915369635@nixpkgs.nixlore.dev>
In-Reply-To: <136542@nixpkgs.nixlore.dev>
References: <136542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136542#issuecomment-915369635
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-136542-to-release-21.05 origin/release-21.05
cd .worktree/backport-136542-to-release-21.05
git checkout -b backport-136542-to-release-21.05
ancref=$(git merge-base 87012577f8dfd59e2b68b8c5f1f442db8b40d2a7 cff78ebaf61e3b13e46735707904e980deaf0614)
git cherry-pick -x $ancref..cff78ebaf61e3b13e46735707904e980deaf0614
```
