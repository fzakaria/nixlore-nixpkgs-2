From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 103.0.1-2 -> 104.0-1
Date: Sun, 28 Aug 2022 22:11:27 +0000
Message-ID: <188574.c1229564467@nixpkgs.nixlore.dev>
In-Reply-To: <188574@nixpkgs.nixlore.dev>
References: <188574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188574#issuecomment-1229564467
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188574-to-release-22.05 origin/release-22.05
cd .worktree/backport-188574-to-release-22.05
git checkout -b backport-188574-to-release-22.05
ancref=$(git merge-base 24df12356d241c7d2ae702a02e97cbe3295fe3d8 eb3cea96da092b437913a2d7efc3e310f2d9f348)
git cherry-pick -x $ancref..eb3cea96da092b437913a2d7efc3e310f2d9f348
```
