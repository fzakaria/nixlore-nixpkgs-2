From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: 1.5.1549 -> 1.5.1556-2
Date: Thu, 14 Oct 2021 22:56:26 +0000
Message-ID: <141665.c943817012@nixpkgs.nixlore.dev>
In-Reply-To: <141665@nixpkgs.nixlore.dev>
References: <141665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141665#issuecomment-943817012
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141665-to-release-21.05 origin/release-21.05
cd .worktree/backport-141665-to-release-21.05
git checkout -b backport-141665-to-release-21.05
ancref=$(git merge-base c254c77513d68256f22014c733d937a5d7554f7d a0b8a902ff240c666f1fe103ba3e38cbce76872a)
git cherry-pick -x $ancref..a0b8a902ff240c666f1fe103ba3e38cbce76872a
```
