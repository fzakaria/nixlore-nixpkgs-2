From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btar: fix build with librsync 1.x; librsync_0_9: drop
Date: Thu, 19 Aug 2021 10:54:14 +0000
Message-ID: <131398.c901814853@nixpkgs.nixlore.dev>
In-Reply-To: <131398@nixpkgs.nixlore.dev>
References: <131398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131398#issuecomment-901814853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131398-to-release-21.05 origin/release-21.05
cd .worktree/backport-131398-to-release-21.05
git checkout -b backport-131398-to-release-21.05
ancref=$(git merge-base 8f67e19b843e590ff739cc6e5691a392861bb406 648aacb65dc8e4203a52b843652430b3d582dfdb)
git cherry-pick -x $ancref..648aacb65dc8e4203a52b843652430b3d582dfdb
```
