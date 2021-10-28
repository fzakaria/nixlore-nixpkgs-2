From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.3.3 -> 14.4.0
Date: Thu, 28 Oct 2021 13:11:18 +0000
Message-ID: <142833.c953830269@nixpkgs.nixlore.dev>
In-Reply-To: <142833@nixpkgs.nixlore.dev>
References: <142833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142833#issuecomment-953830269
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142833-to-release-21.05 origin/release-21.05
cd .worktree/backport-142833-to-release-21.05
git checkout -b backport-142833-to-release-21.05
ancref=$(git merge-base bffe643651a617d526928e74e3c80a89aa005c6c 978b3e19e4c913120f9452bc42a08b262bfec1a0)
git cherry-pick -x $ancref..978b3e19e4c913120f9452bc42a08b262bfec1a0
```
