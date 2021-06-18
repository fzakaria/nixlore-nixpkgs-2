From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bluejeans: Add update script and 2.21.3.2 -> 2.22.0.87
Date: Fri, 18 Jun 2021 14:15:55 +0000
Message-ID: <127335.c864071148@nixpkgs.nixlore.dev>
In-Reply-To: <127335@nixpkgs.nixlore.dev>
References: <127335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127335#issuecomment-864071148
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-127335-to-release-20.09 origin/release-20.09
cd .worktree/backport-127335-to-release-20.09
git checkout -b backport-127335-to-release-20.09
ancref=$(git merge-base 35ff20464476ad44802d9323ce98acc927115a0a 3601c66133d63a213e5c43c4956585c0fb90c2da)
git cherry-pick -x $ancref..3601c66133d63a213e5c43c4956585c0fb90c2da
```
