From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.4 -> 2.1.5
Date: Fri, 24 Jun 2022 04:59:15 +0000
Message-ID: <178632.c1165196717@nixpkgs.nixlore.dev>
In-Reply-To: <178632@nixpkgs.nixlore.dev>
References: <178632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178632#issuecomment-1165196717
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178632-to-release-22.05 origin/release-22.05
cd .worktree/backport-178632-to-release-22.05
git checkout -b backport-178632-to-release-22.05
ancref=$(git merge-base 0d959aa39fad8afe01931d0498c323b4b078419e 8cfcee74b1678205aa82af92f2daeec293d50ced)
git cherry-pick -x $ancref..8cfcee74b1678205aa82af92f2daeec293d50ced
```
