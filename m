From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages_new.sbclPackages.classimp: mark broken
Date: Sat, 11 Feb 2023 14:39:02 +0000
Message-ID: <215833.c1426787432@nixpkgs.nixlore.dev>
In-Reply-To: <215833@nixpkgs.nixlore.dev>
References: <215833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215833#issuecomment-1426787432
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215833-to-release-22.11 origin/release-22.11
cd .worktree/backport-215833-to-release-22.11
git checkout -b backport-215833-to-release-22.11
ancref=$(git merge-base f08bb600991179d631882ddf65b2bbb9ca622a6d bb0065c9a4825b1f9cf09a9f0eaa210415c906e7)
git cherry-pick -x $ancref..bb0065c9a4825b1f9cf09a9f0eaa210415c906e7
```
