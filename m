From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hstspreload: 2021.5.24 -> 2021.5.31
Date: Thu, 03 Jun 2021 10:11:02 +0000
Message-ID: <125473.c853755277@nixpkgs.nixlore.dev>
In-Reply-To: <125473@nixpkgs.nixlore.dev>
References: <125473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125473#issuecomment-853755277
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-125473-to-release-21.05 origin/release-21.05
cd .worktree/backport-125473-to-release-21.05
git checkout -b backport-125473-to-release-21.05
ancref=$(git merge-base 7e4c4da3dff7edb61573b557f5f216fd879ec492 f914eb78cdcc4bbd5730256c5a9acd6d133f1b26)
git cherry-pick -x $ancref..f914eb78cdcc4bbd5730256c5a9acd6d133f1b26
```
