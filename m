From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.1.0 -> 9.1.1
Date: Sat, 10 Dec 2022 17:42:53 +0000
Message-ID: <204148.c1345345132@nixpkgs.nixlore.dev>
In-Reply-To: <204148@nixpkgs.nixlore.dev>
References: <204148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204148#issuecomment-1345345132
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.05
git worktree add -d .worktree/backport-204148-to-staging-22.05 origin/staging-22.05
cd .worktree/backport-204148-to-staging-22.05
git checkout -b backport-204148-to-staging-22.05
ancref=$(git merge-base c9225f8988e6d36ff4810d2e55cdaa151b570cc7 212ef86607fd80caaa9fe29b49f57a63a5d8222c)
git cherry-pick -x $ancref..212ef86607fd80caaa9fe29b49f57a63a5d8222c
```
