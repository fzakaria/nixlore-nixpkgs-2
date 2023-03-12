From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xanmod-kernels: update
Date: Sun, 12 Mar 2023 21:10:57 +0000
Message-ID: <220738.c1465300728@nixpkgs.nixlore.dev>
In-Reply-To: <220738@nixpkgs.nixlore.dev>
References: <220738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220738#issuecomment-1465300728
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-220738-to-release-22.11 origin/release-22.11
cd .worktree/backport-220738-to-release-22.11
git checkout -b backport-220738-to-release-22.11
ancref=$(git merge-base 9f6bee2880a745a3a6e96ece0d783cf3659e917e 1fbde5d93d2ae1d0b4aed2d98beb8c3a9e66cacc)
git cherry-pick -x $ancref..1fbde5d93d2ae1d0b4aed2d98beb8c3a9e66cacc
```
