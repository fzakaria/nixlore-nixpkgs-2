From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersions.nix_2_18: init
Date: Fri, 22 Sep 2023 23:36:31 +0000
Message-ID: <256563.c1732127599@nixpkgs.nixlore.dev>
In-Reply-To: <256563@nixpkgs.nixlore.dev>
References: <256563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256563#issuecomment-1732127599
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-256563-to-release-23.05 origin/release-23.05
cd .worktree/backport-256563-to-release-23.05
git checkout -b backport-256563-to-release-23.05
ancref=$(git merge-base 8a3676e965cd4edaa0c4c8089fd89332da28c2a9 00a343b1b189e9f276b57ebc8b82bf89b135ed1d)
git cherry-pick -x $ancref..00a343b1b189e9f276b57ebc8b82bf89b135ed1d
```
