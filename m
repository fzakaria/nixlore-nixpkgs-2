From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix*: bump
Date: Thu, 03 Jun 2021 02:18:55 +0000
Message-ID: <125259.c853508934@nixpkgs.nixlore.dev>
In-Reply-To: <125259@nixpkgs.nixlore.dev>
References: <125259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125259#issuecomment-853508934
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125259-to-release-20.09 origin/release-20.09
cd .worktree/backport-125259-to-release-20.09
git checkout -b backport-125259-to-release-20.09
ancref=$(git merge-base 7bbee4f003f64576970073e62787dfd26e1a0d74 ff50095bd4121f35e1ca73b4df68912db1bff2a4)
git cherry-pick -x $ancref..ff50095bd4121f35e1ca73b4df68912db1bff2a4
```
