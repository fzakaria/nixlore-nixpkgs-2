From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.10.15 -> 1.11.0
Date: Fri, 15 Jul 2022 10:00:47 +0000
Message-ID: <180273.c1185385721@nixpkgs.nixlore.dev>
In-Reply-To: <180273@nixpkgs.nixlore.dev>
References: <180273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180273#issuecomment-1185385721
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180273-to-release-22.05 origin/release-22.05
cd .worktree/backport-180273-to-release-22.05
git checkout -b backport-180273-to-release-22.05
ancref=$(git merge-base bc0a2c055243884e29f86f1701de23f72a5e40a3 d6a24f09535d649b6c67fa387f91da045c239c58)
git cherry-pick -x $ancref..d6a24f09535d649b6c67fa387f91da045c239c58
```
