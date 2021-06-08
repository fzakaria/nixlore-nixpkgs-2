From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.1.1 -> 2.1.2
Date: Tue, 08 Jun 2021 11:49:54 +0000
Message-ID: <126163.c856695808@nixpkgs.nixlore.dev>
In-Reply-To: <126163@nixpkgs.nixlore.dev>
References: <126163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126163#issuecomment-856695808
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-126163-to-release-20.09 origin/release-20.09
cd .worktree/backport-126163-to-release-20.09
git checkout -b backport-126163-to-release-20.09
ancref=$(git merge-base c5bff358e90389c33ce3cfb23facc5e660fe82b8 b30d8c49e83aab896aa7468aa9585f50f4877c63)
git cherry-pick -x $ancref..b30d8c49e83aab896aa7468aa9585f50f4877c63
```
