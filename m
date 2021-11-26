From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-15 -> 7.1.0-16
Date: Fri, 26 Nov 2021 12:20:46 +0000
Message-ID: <147156.c979939220@nixpkgs.nixlore.dev>
In-Reply-To: <147156@nixpkgs.nixlore.dev>
References: <147156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147156#issuecomment-979939220
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-147156-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-147156-to-staging-21.05
git checkout -b backport-147156-to-staging-21.05
ancref=$(git merge-base 75735ef173a752a906b072ffb4b545e338c30c94 63ea61bcf0be615562d7d8f982c005d6c52d6118)
git cherry-pick -x $ancref..63ea61bcf0be615562d7d8f982c005d6c52d6118
```
