From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.elpaDevelPackages: init
Date: Wed, 14 Jun 2023 03:23:19 +0000
Message-ID: <235947.c1590395946@nixpkgs.nixlore.dev>
In-Reply-To: <235947@nixpkgs.nixlore.dev>
References: <235947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235947#issuecomment-1590395946
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-235947-to-release-23.05 origin/release-23.05
cd .worktree/backport-235947-to-release-23.05
git checkout -b backport-235947-to-release-23.05
ancref=$(git merge-base df34ed41854025f47f8870f044dfeef8661ee194 2d6b28f0680eb5a03c95d51101788ea7f0d70a33)
git cherry-pick -x $ancref..2d6b28f0680eb5a03c95d51101788ea7f0d70a33
```
