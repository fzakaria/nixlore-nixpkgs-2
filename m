From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Clean coqPackages_8_16
Date: Mon, 13 Jun 2022 09:34:21 +0000
Message-ID: <176929.c1153695260@nixpkgs.nixlore.dev>
In-Reply-To: <176929@nixpkgs.nixlore.dev>
References: <176929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176929#issuecomment-1153695260
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176929-to-release-22.05 origin/release-22.05
cd .worktree/backport-176929-to-release-22.05
git checkout -b backport-176929-to-release-22.05
ancref=$(git merge-base ecf2791d8b2a53d72545fc3650b1386f7284c064 7aaf7bf4f231ed9d69eea98632f4127e32b5ef49)
git cherry-pick -x $ancref..7aaf7bf4f231ed9d69eea98632f4127e32b5ef49
```
