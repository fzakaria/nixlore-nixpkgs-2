From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-18_x: 18.4.0 -> 18.5.0
Date: Sat, 09 Jul 2022 05:37:03 +0000
Message-ID: <180665.c1179483850@nixpkgs.nixlore.dev>
In-Reply-To: <180665@nixpkgs.nixlore.dev>
References: <180665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180665#issuecomment-1179483850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180665-to-release-22.05 origin/release-22.05
cd .worktree/backport-180665-to-release-22.05
git checkout -b backport-180665-to-release-22.05
ancref=$(git merge-base 42100e31bfa5ad169e7bc7356ad83fe9f817e34e c23ba198feacff9df7743f535b4609ff05450b2f)
git cherry-pick -x $ancref..c23ba198feacff9df7743f535b4609ff05450b2f
```
