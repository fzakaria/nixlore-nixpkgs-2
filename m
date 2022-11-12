From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 374 -> 375 (security fix)
Date: Sat, 12 Nov 2022 14:33:41 +0000
Message-ID: <200550.c1312494818@nixpkgs.nixlore.dev>
In-Reply-To: <200550@nixpkgs.nixlore.dev>
References: <200550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200550#issuecomment-1312494818
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200550-to-release-22.05 origin/release-22.05
cd .worktree/backport-200550-to-release-22.05
git checkout -b backport-200550-to-release-22.05
ancref=$(git merge-base 722f7cc222187650ff2fe16cb461d701ab2e932f 878a14677fcf5773401b0d084073458535377193)
git cherry-pick -x $ancref..878a14677fcf5773401b0d084073458535377193
```
