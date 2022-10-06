From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Install radv override configs into $out
Date: Thu, 06 Oct 2022 16:38:24 +0000
Message-ID: <194025.c1270385616@nixpkgs.nixlore.dev>
In-Reply-To: <194025@nixpkgs.nixlore.dev>
References: <194025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194025#issuecomment-1270385616
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-194025-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-194025-to-staging-22.05
git checkout -b backport-194025-to-staging-22.05
ancref=$(git merge-base 57b17174057816eebc2d5e0f9a7870d87a23d2ef dd3fc58112987982146bb5978eb6019e457c10ad)
git cherry-pick -x $ancref..dd3fc58112987982146bb5978eb6019e457c10ad
```
