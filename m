From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sozu: 0.15.3 -> 0.15.4
Date: Sun, 17 Sep 2023 08:02:42 +0000
Message-ID: <255284.c1722419287@nixpkgs.nixlore.dev>
In-Reply-To: <255284@nixpkgs.nixlore.dev>
References: <255284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255284#issuecomment-1722419287
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-255284-to-release-23.05 origin/release-23.05
cd .worktree/backport-255284-to-release-23.05
git checkout -b backport-255284-to-release-23.05
ancref=$(git merge-base a5c5269da6b1f818736331845a575de3f0ce4c6b af420b010a4e3b52d2b515b2b2d12b7cdba35629)
git cherry-pick -x $ancref..af420b010a4e3b52d2b515b2b2d12b7cdba35629
```
