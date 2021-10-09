From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.scrapy: 2.5.0 -> 2.5.1
Date: Sat, 09 Oct 2021 13:47:55 +0000
Message-ID: <141068.c939300223@nixpkgs.nixlore.dev>
In-Reply-To: <141068@nixpkgs.nixlore.dev>
References: <141068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141068#issuecomment-939300223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-141068-to-release-21.05 origin/release-21.05
cd .worktree/backport-141068-to-release-21.05
git checkout -b backport-141068-to-release-21.05
ancref=$(git merge-base 2c2867dddeb4e12fa2005bb7600b58111bcd0fb4 508d862dc72a4c2a1cb06700ab28ac319961e925)
git cherry-pick -x $ancref..508d862dc72a4c2a1cb06700ab28ac319961e925
```
