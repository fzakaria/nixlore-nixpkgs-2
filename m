From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 5.12.19
Date: Mon, 26 Jul 2021 14:39:35 +0000
Message-ID: <131113.c886762198@nixpkgs.nixlore.dev>
In-Reply-To: <131113@nixpkgs.nixlore.dev>
References: <131113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131113#issuecomment-886762198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131113-to-release-21.05 origin/release-21.05
cd .worktree/backport-131113-to-release-21.05
git checkout -b backport-131113-to-release-21.05
ancref=$(git merge-base f98bc23805c5956314f0c0359794225a2557088f b15b762d871e1cc4fd08fbea11261de5d78fcd71)
git cherry-pick -x $ancref..b15b762d871e1cc4fd08fbea11261de5d78fcd71
```
