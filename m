From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: disable tests on risc-v
Date: Sat, 27 May 2023 22:11:51 +0000
Message-ID: <234472.c1565706691@nixpkgs.nixlore.dev>
In-Reply-To: <234472@nixpkgs.nixlore.dev>
References: <234472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234472#issuecomment-1565706691
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-234472-to-release-22.11 origin/release-22.11
cd .worktree/backport-234472-to-release-22.11
git checkout -b backport-234472-to-release-22.11
ancref=$(git merge-base b65bce55a204339460d6b582eb870e883db31ec3 0f7191d6d96238f7dc1d6ceb2f21495b9d3e3767)
git cherry-pick -x $ancref..0f7191d6d96238f7dc1d6ceb2f21495b9d3e3767
```
