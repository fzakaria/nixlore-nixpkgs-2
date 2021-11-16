From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-11-15
Date: Tue, 16 Nov 2021 11:06:02 +0000
Message-ID: <146178.c970161899@nixpkgs.nixlore.dev>
In-Reply-To: <146178@nixpkgs.nixlore.dev>
References: <146178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146178#issuecomment-970161899
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146178-to-release-21.05 origin/release-21.05
cd .worktree/backport-146178-to-release-21.05
git checkout -b backport-146178-to-release-21.05
ancref=$(git merge-base a5deae807ec3b2200b6153bdd2614dca265d2ff6 f726b6c47689da09e664c173557a53e4467963c9)
git cherry-pick -x $ancref..f726b6c47689da09e664c173557a53e4467963c9
```
