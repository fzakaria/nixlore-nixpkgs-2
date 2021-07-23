From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.31 -> 0.3.32
Date: Fri, 23 Jul 2021 16:26:50 +0000
Message-ID: <130982.c885755225@nixpkgs.nixlore.dev>
In-Reply-To: <130982@nixpkgs.nixlore.dev>
References: <130982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130982#issuecomment-885755225
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130982-to-release-21.05 origin/release-21.05
cd .worktree/backport-130982-to-release-21.05
git checkout -b backport-130982-to-release-21.05
ancref=$(git merge-base 61ac6539fc420ab21f606e534ef2711bfe4c5e1e c6ff26b19fa083e111005d06e8a4a15625976e66)
git cherry-pick -x $ancref..c6ff26b19fa083e111005d06e8a4a15625976e66
```
