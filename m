From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 496 -> 497
Date: Sat, 03 Sep 2022 16:39:15 +0000
Message-ID: <188508.c1236161274@nixpkgs.nixlore.dev>
In-Reply-To: <188508@nixpkgs.nixlore.dev>
References: <188508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188508#issuecomment-1236161274
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188508-to-release-22.05 origin/release-22.05
cd .worktree/backport-188508-to-release-22.05
git checkout -b backport-188508-to-release-22.05
ancref=$(git merge-base 7d2f19cb709841de4e403f7fb0abacc4f31aeb74 5ac6f87f64aae63b5074f31346b72bc6880c537c)
git cherry-pick -x $ancref..5ac6f87f64aae63b5074f31346b72bc6880c537c
```
