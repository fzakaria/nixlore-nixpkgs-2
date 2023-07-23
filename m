From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabase: 0.46.6 -> 0.46.6.1
Date: Sun, 23 Jul 2023 15:25:07 +0000
Message-ID: <244675.c1646868835@nixpkgs.nixlore.dev>
In-Reply-To: <244675@nixpkgs.nixlore.dev>
References: <244675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244675#issuecomment-1646868835
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244675-to-release-23.05 origin/release-23.05
cd .worktree/backport-244675-to-release-23.05
git checkout -b backport-244675-to-release-23.05
ancref=$(git merge-base 1708e6ad6340829bda29739ffa16a33c124cffd1 4fc66686f318f7eacf0c1cfd95e75ed15e312123)
git cherry-pick -x $ancref..4fc66686f318f7eacf0c1cfd95e75ed15e312123
```
