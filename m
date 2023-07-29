From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821au: 2023-07-20 -> 2023-07-23
Date: Sat, 29 Jul 2023 18:22:18 +0000
Message-ID: <245027.c1656812054@nixpkgs.nixlore.dev>
In-Reply-To: <245027@nixpkgs.nixlore.dev>
References: <245027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245027#issuecomment-1656812054
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245027-to-release-23.05 origin/release-23.05
cd .worktree/backport-245027-to-release-23.05
git checkout -b backport-245027-to-release-23.05
ancref=$(git merge-base 784edf766b8f30e4a395e7490d73811f23019874 710796a1b547784852a6713544653a28196bf942)
git cherry-pick -x $ancref..710796a1b547784852a6713544653a28196bf942
```
