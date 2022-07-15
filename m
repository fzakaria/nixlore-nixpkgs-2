From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.37.0 -> 2.37.1
Date: Fri, 15 Jul 2022 21:54:32 +0000
Message-ID: <181286.c1185975722@nixpkgs.nixlore.dev>
In-Reply-To: <181286@nixpkgs.nixlore.dev>
References: <181286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181286#issuecomment-1185975722
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-181286-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-181286-to-staging-22.05
git checkout -b backport-181286-to-staging-22.05
ancref=$(git merge-base 695f489e7470c013027f5ede8278f180f9a0548a 373a2dafd51b43d53ea1f9ce7a08cfaec0ebd34b)
git cherry-pick -x $ancref..373a2dafd51b43d53ea1f9ce7a08cfaec0ebd34b
```
