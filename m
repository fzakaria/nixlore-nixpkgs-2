From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.1.38 -> 1.1.42
Date: Fri, 29 Oct 2021 21:20:10 +0000
Message-ID: <143639.c955054681@nixpkgs.nixlore.dev>
In-Reply-To: <143639@nixpkgs.nixlore.dev>
References: <143639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143639#issuecomment-955054681
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143639-to-release-21.05 origin/release-21.05
cd .worktree/backport-143639-to-release-21.05
git checkout -b backport-143639-to-release-21.05
ancref=$(git merge-base 85850ea4fccb0223d34695a428f0104de1cf7110 b9170bf9e0e4d4791ab7fcfb610cc88a90869590)
git cherry-pick -x $ancref..b9170bf9e0e4d4791ab7fcfb610cc88a90869590
```
