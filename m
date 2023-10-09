From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-cli: 4.5 -> 4.6
Date: Mon, 09 Oct 2023 20:51:43 +0000
Message-ID: <248966.c1753830381@nixpkgs.nixlore.dev>
In-Reply-To: <248966@nixpkgs.nixlore.dev>
References: <248966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248966#issuecomment-1753830381
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-248966-to-release-23.05 origin/release-23.05
cd .worktree/backport-248966-to-release-23.05
git checkout -b backport-248966-to-release-23.05
ancref=$(git merge-base 9431eb9fee8df2da694d1d4e245d535cff76ded9 05ff3adc4e933e7baf714caa00ae04dfda68b8bd)
git cherry-pick -x $ancref..05ff3adc4e933e7baf714caa00ae04dfda68b8bd
```
