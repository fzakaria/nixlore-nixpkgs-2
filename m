From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 105.0-1 -> 105.0.1-1
Date: Fri, 30 Sep 2022 17:40:19 +0000
Message-ID: <193549.c1263843753@nixpkgs.nixlore.dev>
In-Reply-To: <193549@nixpkgs.nixlore.dev>
References: <193549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193549#issuecomment-1263843753
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193549-to-release-22.05 origin/release-22.05
cd .worktree/backport-193549-to-release-22.05
git checkout -b backport-193549-to-release-22.05
ancref=$(git merge-base 26c27a7a0b6ab7e74a6235a9047d121cb3a18c88 2fa99053a66633484622dc84548d3566fee92645)
git cherry-pick -x $ancref..2fa99053a66633484622dc84548d3566fee92645
```
