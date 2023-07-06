From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde/gear: 24.03.2 -> 24.03.3
Date: Thu, 06 Jul 2023 20:32:17 +0000
Message-ID: <241959.c1624273845@nixpkgs.nixlore.dev>
In-Reply-To: <241959@nixpkgs.nixlore.dev>
References: <241959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241959#issuecomment-1624273845
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241959-to-release-23.05 origin/release-23.05
cd .worktree/backport-241959-to-release-23.05
git checkout -b backport-241959-to-release-23.05
ancref=$(git merge-base 0ad0cc50395a085200bd7901258118e75a1c63ba eed97e1623e30cd7b2c469d5197d1d148cdeac76)
git cherry-pick -x $ancref..eed97e1623e30cd7b2c469d5197d1d148cdeac76
```
