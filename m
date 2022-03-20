From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vice: add desktop items for all computer model emulators
Date: Sun, 20 Mar 2022 19:48:47 +0000
Message-ID: <164984.c1073336271@nixpkgs.nixlore.dev>
In-Reply-To: <164984@nixpkgs.nixlore.dev>
References: <164984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164984#issuecomment-1073336271
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-164984-to-release-21.11 origin/release-21.11
cd .worktree/backport-164984-to-release-21.11
git checkout -b backport-164984-to-release-21.11
ancref=$(git merge-base 3d41c5901122c7eff18422567bd3f124fef83563 6575433b6d6292452f27cc6a8ace9078263f7fce)
git cherry-pick -x $ancref..6575433b6d6292452f27cc6a8ace9078263f7fce
```
