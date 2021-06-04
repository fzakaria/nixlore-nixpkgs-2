From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ati_drivers_x11: move to alias set
Date: Fri, 04 Jun 2021 05:25:46 +0000
Message-ID: <125564.c854368291@nixpkgs.nixlore.dev>
In-Reply-To: <125564@nixpkgs.nixlore.dev>
References: <125564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125564#issuecomment-854368291
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125564-to-release-20.09 origin/release-20.09
cd .worktree/backport-125564-to-release-20.09
git checkout -b backport-125564-to-release-20.09
ancref=$(git merge-base 1e5e12d73532d926f43f0ecec6869d40f0cbc77c 095e6fdd126c91f3196bf19cbbc5caf8d6c292a9)
git cherry-pick -x $ancref..095e6fdd126c91f3196bf19cbbc5caf8d6c292a9
```
