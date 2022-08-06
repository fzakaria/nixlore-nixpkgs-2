From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: pull upstream fix for grayscale aliasing bug
Date: Sat, 06 Aug 2022 18:24:48 +0000
Message-ID: <185394.c1207259900@nixpkgs.nixlore.dev>
In-Reply-To: <185394@nixpkgs.nixlore.dev>
References: <185394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185394#issuecomment-1207259900
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-185394-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-185394-to-staging-22.05
git checkout -b backport-185394-to-staging-22.05
ancref=$(git merge-base 6f8fdc5b87b3887d17c8207149bc11acd3ef1b3e b55345f13146e097f4564a71e0ef66a4987d9c66)
git cherry-pick -x $ancref..b55345f13146e097f4564a71e0ef66a4987d9c66
```
