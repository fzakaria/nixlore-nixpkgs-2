From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: 3.2.0 -> 3.2.1
Date: Mon, 06 Dec 2021 22:21:02 +0000
Message-ID: <147535.c987293558@nixpkgs.nixlore.dev>
In-Reply-To: <147535@nixpkgs.nixlore.dev>
References: <147535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147535#issuecomment-987293558
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-147535-to-release-21.05 origin/release-21.05
cd .worktree/backport-147535-to-release-21.05
git checkout -b backport-147535-to-release-21.05
ancref=$(git merge-base 68331b5812c2ee256a96427ed9617491dee9501c 73b3f81d96f266d4acab6bf96a77e5f68558d1cf)
git cherry-pick -x $ancref..73b3f81d96f266d4acab6bf96a77e5f68558d1cf
```
