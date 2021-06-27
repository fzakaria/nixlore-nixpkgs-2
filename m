From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: match all features on homepage
Date: Sun, 27 Jun 2021 16:59:54 +0000
Message-ID: <128252.c869194395@nixpkgs.nixlore.dev>
In-Reply-To: <128252@nixpkgs.nixlore.dev>
References: <128252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128252#issuecomment-869194395
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-128252-to-release-21.05 origin/release-21.05
cd .worktree/backport-128252-to-release-21.05
git checkout -b backport-128252-to-release-21.05
ancref=$(git merge-base aedc67d64f47e38000b4dc882e37fd665e126166 6f1dfda75dcca3f5d95d6aea970fd611433aedeb)
git cherry-pick -x $ancref..6f1dfda75dcca3f5d95d6aea970fd611433aedeb
```
