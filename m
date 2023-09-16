From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.6.0 -> 2.6.1
Date: Sat, 16 Sep 2023 18:12:30 +0000
Message-ID: <254323.c1722285448@nixpkgs.nixlore.dev>
In-Reply-To: <254323@nixpkgs.nixlore.dev>
References: <254323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254323#issuecomment-1722285448
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254323-to-release-23.05 origin/release-23.05
cd .worktree/backport-254323-to-release-23.05
git checkout -b backport-254323-to-release-23.05
ancref=$(git merge-base 695ec163844aa9942b1e0cd2e36dfd16d7911044 b7e82cf0fad9d77b98a9757581b4940074b76c2c)
git cherry-pick -x $ancref..b7e82cf0fad9d77b98a9757581b4940074b76c2c
```
