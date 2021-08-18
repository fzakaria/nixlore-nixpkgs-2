From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: 91.0 -> 91.0.1; firefox-esr-91: 91.0esr -> 91.0.1esr; firefox-esr-78: 78.12.0esr -> 78.13.0esr
Date: Wed, 18 Aug 2021 12:37:58 +0000
Message-ID: <134584.c901079826@nixpkgs.nixlore.dev>
In-Reply-To: <134584@nixpkgs.nixlore.dev>
References: <134584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134584#issuecomment-901079826
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134584-to-release-21.05 origin/release-21.05
cd .worktree/backport-134584-to-release-21.05
git checkout -b backport-134584-to-release-21.05
ancref=$(git merge-base a03369bd31682983b3669c88ef975289e9f34411 027b2ac2eb415d4efc49a044b596f01c5d0125ae)
git cherry-pick -x $ancref..027b2ac2eb415d4efc49a044b596f01c5d0125ae
```
