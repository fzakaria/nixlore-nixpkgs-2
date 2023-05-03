From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon-bin: 32.1.0 -> 32.1.1
Date: Wed, 03 May 2023 00:45:25 +0000
Message-ID: <227892.c1532319855@nixpkgs.nixlore.dev>
In-Reply-To: <227892@nixpkgs.nixlore.dev>
References: <227892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227892#issuecomment-1532319855
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-227892-to-release-22.11 origin/release-22.11
cd .worktree/backport-227892-to-release-22.11
git checkout -b backport-227892-to-release-22.11
ancref=$(git merge-base b2d51541a37678ad4e870f75326b6e68daf3b3c7 6633151db3de14c3d2f1762876292e7d1585338a)
git cherry-pick -x $ancref..6633151db3de14c3d2f1762876292e7d1585338a
```
