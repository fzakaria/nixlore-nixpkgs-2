From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icewm: 3.1.0 -> 3.2.0
Date: Fri, 04 Nov 2022 01:37:56 +0000
Message-ID: <199343.c1302854117@nixpkgs.nixlore.dev>
In-Reply-To: <199343@nixpkgs.nixlore.dev>
References: <199343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199343#issuecomment-1302854117
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199343-to-release-22.05 origin/release-22.05
cd .worktree/backport-199343-to-release-22.05
git checkout -b backport-199343-to-release-22.05
ancref=$(git merge-base 5196625a158d6fd7ddd6701850a624bab55655a9 e1d491daf5eb9e6cb4f58b35233f23b5b31f062c)
git cherry-pick -x $ancref..e1d491daf5eb9e6cb4f58b35233f23b5b31f062c
```
