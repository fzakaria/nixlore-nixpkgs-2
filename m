From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix hooks invoked in `installPhase`
Date: Fri, 16 Dec 2022 22:18:13 +0000
Message-ID: <206457.c1355721369@nixpkgs.nixlore.dev>
In-Reply-To: <206457@nixpkgs.nixlore.dev>
References: <206457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206457#issuecomment-1355721369
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-206457-to-release-22.11 origin/release-22.11
cd .worktree/backport-206457-to-release-22.11
git checkout -b backport-206457-to-release-22.11
ancref=$(git merge-base 3fd9b03414ece8ccc1b1146f4461a48b7c331eff 46ac366b4c5b425582673ac673bb4c042f3504e9)
git cherry-pick -x $ancref..46ac366b4c5b425582673ac673bb4c042f3504e9
```
