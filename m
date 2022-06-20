From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Fix grep in test after gdb bump
Date: Mon, 20 Jun 2022 13:38:15 +0000
Message-ID: <178128.c1160461570@nixpkgs.nixlore.dev>
In-Reply-To: <178128@nixpkgs.nixlore.dev>
References: <178128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178128#issuecomment-1160461570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178128-to-release-22.05 origin/release-22.05
cd .worktree/backport-178128-to-release-22.05
git checkout -b backport-178128-to-release-22.05
ancref=$(git merge-base cb058dc7ea65b3f853672386433ca628a1fced1f 1ff67969b50081ac47bb2ed75f453234f6167176)
git cherry-pick -x $ancref..1ff67969b50081ac47bb2ed75f453234f6167176
```
