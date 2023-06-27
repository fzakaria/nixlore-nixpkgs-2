From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: remove dotnet-specific dependencies
Date: Tue, 27 Jun 2023 15:52:41 +0000
Message-ID: <239236.c1609796811@nixpkgs.nixlore.dev>
In-Reply-To: <239236@nixpkgs.nixlore.dev>
References: <239236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239236#issuecomment-1609796811
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239236-to-release-23.05 origin/release-23.05
cd .worktree/backport-239236-to-release-23.05
git checkout -b backport-239236-to-release-23.05
ancref=$(git merge-base 2b681cc2ab04ccacef6f718ae3ff977f7c1b4aa9 de1ca081be5489f00ae56c036a27090fdd30cd13)
git cherry-pick -x $ancref..de1ca081be5489f00ae56c036a27090fdd30cd13
```
