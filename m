From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.impacket: 0.9.22 -> 0.9.23
Date: Sat, 19 Jun 2021 17:12:32 +0000
Message-ID: <127449.c864437793@nixpkgs.nixlore.dev>
In-Reply-To: <127449@nixpkgs.nixlore.dev>
References: <127449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127449#issuecomment-864437793
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-127449-to-release-20.09 origin/release-20.09
cd .worktree/backport-127449-to-release-20.09
git checkout -b backport-127449-to-release-20.09
ancref=$(git merge-base 353c081de2fc7193afb9cc176e3e36b66400e93a 31c39c11ca197f2e64ca90dcb329ff052d9bde68)
git cherry-pick -x $ancref..31c39c11ca197f2e64ca90dcb329ff052d9bde68
```
