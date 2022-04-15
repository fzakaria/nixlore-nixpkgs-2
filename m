From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: bumps (April 2022)
Date: Fri, 15 Apr 2022 06:47:39 +0000
Message-ID: <168514.c1099898620@nixpkgs.nixlore.dev>
In-Reply-To: <168514@nixpkgs.nixlore.dev>
References: <168514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168514#issuecomment-1099898620
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-168514-to-release-21.11 origin/release-21.11
cd .worktree/backport-168514-to-release-21.11
git checkout -b backport-168514-to-release-21.11
ancref=$(git merge-base c0cd99801e1533b79dcd817f02b01359a9b598c3 abb096f629d69fba4067ed4542ce871548948436)
git cherry-pick -x $ancref..abb096f629d69fba4067ed4542ce871548948436
```
