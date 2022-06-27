From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: 3.77 -> 3.80
Date: Mon, 27 Jun 2022 13:59:09 +0000
Message-ID: <178862.c1167388940@nixpkgs.nixlore.dev>
In-Reply-To: <178862@nixpkgs.nixlore.dev>
References: <178862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178862#issuecomment-1167388940
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-178862-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-178862-to-staging-21.11
git checkout -b backport-178862-to-staging-21.11
ancref=$(git merge-base add6a3b7dc1d693654e2973456a0d4992cd38911 04be37dead641c3d08cc179428e106e01352c907)
git cherry-pick -x $ancref..04be37dead641c3d08cc179428e106e01352c907
```
