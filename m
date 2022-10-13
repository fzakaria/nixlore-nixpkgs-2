From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.6.5 -> 0.6.6
Date: Thu, 13 Oct 2022 21:02:42 +0000
Message-ID: <193489.c1278175642@nixpkgs.nixlore.dev>
In-Reply-To: <193489@nixpkgs.nixlore.dev>
References: <193489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193489#issuecomment-1278175642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-193489-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-193489-to-staging-22.05
git checkout -b backport-193489-to-staging-22.05
ancref=$(git merge-base 5492cb0f9c4d90cbfe277aa4152ef80ef3fbfe89 ff3dd66849b724cf51c67d58410422067e63641b)
git cherry-pick -x $ancref..ff3dd66849b724cf51c67d58410422067e63641b
```
