From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.296.2 -> 2.297.0
Date: Thu, 29 Sep 2022 15:04:55 +0000
Message-ID: <193530.c1262414791@nixpkgs.nixlore.dev>
In-Reply-To: <193530@nixpkgs.nixlore.dev>
References: <193530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193530#issuecomment-1262414791
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193530-to-release-22.05 origin/release-22.05
cd .worktree/backport-193530-to-release-22.05
git checkout -b backport-193530-to-release-22.05
ancref=$(git merge-base 213c5409c3808ca1e58b2f66c91e0d78c46da3a8 1da460cb725bccf6ce3add684f6c3cbde5231c5b)
git cherry-pick -x $ancref..1da460cb725bccf6ce3add684f6c3cbde5231c5b
```
