From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_16: 2.16.0 -> 2.16.1
Date: Wed, 07 Jun 2023 10:12:08 +0000
Message-ID: <236268.c1580391931@nixpkgs.nixlore.dev>
In-Reply-To: <236268@nixpkgs.nixlore.dev>
References: <236268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236268#issuecomment-1580391931
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236268-to-release-23.05 origin/release-23.05
cd .worktree/backport-236268-to-release-23.05
git checkout -b backport-236268-to-release-23.05
ancref=$(git merge-base 7b85b3a362a7001840bab4472302ff52c85f610c 03972059c325fe3783c812043b45025cfa10ba6b)
git cherry-pick -x $ancref..03972059c325fe3783c812043b45025cfa10ba6b
```
