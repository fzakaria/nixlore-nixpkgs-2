From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: fix ICD vendor path for NixOS
Date: Fri, 07 Jan 2022 17:23:41 +0000
Message-ID: <145150.c1007589513@nixpkgs.nixlore.dev>
In-Reply-To: <145150@nixpkgs.nixlore.dev>
References: <145150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145150#issuecomment-1007589513
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-145150-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-145150-to-staging-21.11
git checkout -b backport-145150-to-staging-21.11
ancref=$(git merge-base b1d2f20ea8e04d6211bc20d3eb6d4c5c08b7db86 437fa8d107c1976f9e537d2999c452e007e96072)
git cherry-pick -x $ancref..437fa8d107c1976f9e537d2999c452e007e96072
```
