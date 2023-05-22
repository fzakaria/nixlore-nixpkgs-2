From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: always depend on ubootTools
Date: Mon, 22 May 2023 19:39:00 +0000
Message-ID: <233394.c1557838133@nixpkgs.nixlore.dev>
In-Reply-To: <233394@nixpkgs.nixlore.dev>
References: <233394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233394#issuecomment-1557838133
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-23.05
git worktree add -d .worktree/backport-233394-to-staging-23.05 origin/staging-23.05
cd .worktree/backport-233394-to-staging-23.05
git checkout -b backport-233394-to-staging-23.05
ancref=$(git merge-base 2a264a4a2070325921b13230b77620b175d2c559 e5e02f3214ae381142606cf5defc35888d73f883)
git cherry-pick -x $ancref..e5e02f3214ae381142606cf5defc35888d73f883
```
