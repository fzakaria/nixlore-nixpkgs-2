From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.8 -> 0.1.9
Date: Thu, 30 Jun 2022 20:03:31 +0000
Message-ID: <179738.c1171624869@nixpkgs.nixlore.dev>
In-Reply-To: <179738@nixpkgs.nixlore.dev>
References: <179738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179738#issuecomment-1171624869
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179738-to-release-22.05 origin/release-22.05
cd .worktree/backport-179738-to-release-22.05
git checkout -b backport-179738-to-release-22.05
ancref=$(git merge-base ff3d914ad786bf484e04dfaf3990e5d6efaea12b e7d52cc26c5cbbfffa7dcedc7ab9b7ddff6bc234)
git cherry-pick -x $ancref..e7d52cc26c5cbbfffa7dcedc7ab9b7ddff6bc234
```
