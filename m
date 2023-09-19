From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.68.0 -> 0.68.1
Date: Tue, 19 Sep 2023 21:30:59 +0000
Message-ID: <256049.c1726529806@nixpkgs.nixlore.dev>
In-Reply-To: <256049@nixpkgs.nixlore.dev>
References: <256049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256049#issuecomment-1726529806
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256049-to-release-23.05 origin/release-23.05
cd .worktree/backport-256049-to-release-23.05
git checkout -b backport-256049-to-release-23.05
ancref=$(git merge-base 4f474548a17898b05d10af0c0d3562f55cfd51a4 fdce1f549f128dbcb9d946f5166034ed132ee445)
git cherry-pick -x $ancref..fdce1f549f128dbcb9d946f5166034ed132ee445
```
