From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xrootd: wrap executables with [DY]LD_LIBRARY_PATH prefix
Date: Fri, 20 Oct 2023 05:09:42 +0000
Message-ID: <244545.c1772090816@nixpkgs.nixlore.dev>
In-Reply-To: <244545@nixpkgs.nixlore.dev>
References: <244545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244545#issuecomment-1772090816
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-244545-to-release-23.05 origin/release-23.05
cd .worktree/backport-244545-to-release-23.05
git checkout -b backport-244545-to-release-23.05
ancref=$(git merge-base 91991a339a45b7f28d49a1371b65642016e5905f 95f76d1d100df7126ce202606745557710aa1c33)
git cherry-pick -x $ancref..95f76d1d100df7126ce202606745557710aa1c33
```
