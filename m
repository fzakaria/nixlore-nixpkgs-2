From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.protonvpn-nm-lib: 3.11.0 -> 3.12.0
Date: Tue, 13 Sep 2022 06:27:28 +0000
Message-ID: <190497.c1244957123@nixpkgs.nixlore.dev>
In-Reply-To: <190497@nixpkgs.nixlore.dev>
References: <190497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190497#issuecomment-1244957123
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-190497-to-release-22.05 origin/release-22.05
cd .worktree/backport-190497-to-release-22.05
git checkout -b backport-190497-to-release-22.05
ancref=$(git merge-base 33a858b0c8e9e54974c1377cf9e2740938699e4a 94df850d3e9a753f37e5eccc6a7211e933e24676)
git cherry-pick -x $ancref..94df850d3e9a753f37e5eccc6a7211e933e24676
```
