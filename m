From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icingaweb2: 2.9.4 -> 2.9.5
Date: Wed, 08 Dec 2021 10:24:40 +0000
Message-ID: <149253.c988684605@nixpkgs.nixlore.dev>
In-Reply-To: <149253@nixpkgs.nixlore.dev>
References: <149253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149253#issuecomment-988684605
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-149253-to-release-21.05 origin/release-21.05
cd .worktree/backport-149253-to-release-21.05
git checkout -b backport-149253-to-release-21.05
ancref=$(git merge-base 157a4acfbf4cf3ef2d9bc76e784dc86f26246fe1 b9fc29de15712ca062329a1ec84040d0a1f81c04)
git cherry-pick -x $ancref..b9fc29de15712ca062329a1ec84040d0a1f81c04
```
