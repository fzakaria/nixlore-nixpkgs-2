From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: 3.83 -> 3.84
Date: Fri, 14 Oct 2022 00:04:30 +0000
Message-ID: <195829.c1278300803@nixpkgs.nixlore.dev>
In-Reply-To: <195829@nixpkgs.nixlore.dev>
References: <195829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195829#issuecomment-1278300803
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-195829-to-release-22.05 origin/release-22.05
cd .worktree/backport-195829-to-release-22.05
git checkout -b backport-195829-to-release-22.05
ancref=$(git merge-base d0c935df26d69847ddca8f5feda9752a6ae29e52 989e8d85685e3a1d3d3aee1b74f3651c130bbd56)
git cherry-pick -x $ancref..989e8d85685e3a1d3d3aee1b74f3651c130bbd56
```
