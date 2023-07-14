From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: 3.2.5 -> 3.2.7 (also fix build on kernel >= 6.4)
Date: Fri, 14 Jul 2023 07:36:15 +0000
Message-ID: <243064.c1635433424@nixpkgs.nixlore.dev>
In-Reply-To: <243064@nixpkgs.nixlore.dev>
References: <243064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243064#issuecomment-1635433424
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-243064-to-release-23.05 origin/release-23.05
cd .worktree/backport-243064-to-release-23.05
git checkout -b backport-243064-to-release-23.05
ancref=$(git merge-base 207321e00ad832d68613c82570cc5cc45f9706eb 95026c0ba37a7b3500464872df80d4719eaf9e01)
git cherry-pick -x $ancref..95026c0ba37a7b3500464872df80d4719eaf9e01
```
