From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linux kernel updates 2022-07-04
Date: Tue, 05 Jul 2022 11:08:42 +0000
Message-ID: <180092.c1174934938@nixpkgs.nixlore.dev>
In-Reply-To: <180092@nixpkgs.nixlore.dev>
References: <180092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180092#issuecomment-1174934938
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180092-to-release-22.05 origin/release-22.05
cd .worktree/backport-180092-to-release-22.05
git checkout -b backport-180092-to-release-22.05
ancref=$(git merge-base 2e37f787c9d8fc954d9e490835bf32b5a0f0c034 111751879d8a0d59c20eae929b95b93fc7aef68f)
git cherry-pick -x $ancref..111751879d8a0d59c20eae929b95b93fc7aef68f
```
