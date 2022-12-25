From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.num2words: 0.5.11 -> 0.5.12
Date: Sun, 25 Dec 2022 11:22:24 +0000
Message-ID: <187540.c1364665671@nixpkgs.nixlore.dev>
In-Reply-To: <187540@nixpkgs.nixlore.dev>
References: <187540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187540#issuecomment-1364665671
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-187540-to-release-22.11 origin/release-22.11
cd .worktree/backport-187540-to-release-22.11
git checkout -b backport-187540-to-release-22.11
ancref=$(git merge-base 674a334425dddcf6ebf740dbfe403f6af8e63274 cda1cb143e307001a164592874421cba332323bd)
git cherry-pick -x $ancref..cda1cb143e307001a164592874421cba332323bd
```
