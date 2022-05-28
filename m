From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.0.3 -> 22.0.4
Date: Sat, 28 May 2022 16:01:57 +0000
Message-ID: <174793.c1140289043@nixpkgs.nixlore.dev>
In-Reply-To: <174793@nixpkgs.nixlore.dev>
References: <174793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174793#issuecomment-1140289043
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-174793-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-174793-to-staging-22.05
git checkout -b backport-174793-to-staging-22.05
ancref=$(git merge-base 9e461b9399d686028e6f5f237122f066166f8a40 b3fa0c3f864a1ea0dfe4c7dd72a7e38e1cbd4d76)
git cherry-pick -x $ancref..b3fa0c3f864a1ea0dfe4c7dd72a7e38e1cbd4d76
```
