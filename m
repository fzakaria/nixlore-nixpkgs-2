From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.31.2 -> 0.32.0
Date: Tue, 19 Sep 2023 20:37:37 +0000
Message-ID: <256093.c1726433631@nixpkgs.nixlore.dev>
In-Reply-To: <256093@nixpkgs.nixlore.dev>
References: <256093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256093#issuecomment-1726433631
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256093-to-release-23.05 origin/release-23.05
cd .worktree/backport-256093-to-release-23.05
git checkout -b backport-256093-to-release-23.05
ancref=$(git merge-base 85fd87463918c383c46f8725b96eea6e63cf5d4f 24b86174da2f583d5b1ea14960a81495898a2e4a)
git cherry-pick -x $ancref..24b86174da2f583d5b1ea14960a81495898a2e4a
```
