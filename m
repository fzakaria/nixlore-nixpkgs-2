From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.32-46 -> 2.32-48
Date: Wed, 23 Jun 2021 20:16:35 +0000
Message-ID: <126551.c867128708@nixpkgs.nixlore.dev>
In-Reply-To: <126551@nixpkgs.nixlore.dev>
References: <126551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126551#issuecomment-867128708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-126551-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-126551-to-staging-21.05
git checkout -b backport-126551-to-staging-21.05
ancref=$(git merge-base f023076314c6ffa2ebd8017c31ce7b1f18e44a79 e58564267b173d51157847eb5453bfa735268604)
git cherry-pick -x $ancref..e58564267b173d51157847eb5453bfa735268604
```
