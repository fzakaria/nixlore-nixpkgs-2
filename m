From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rt_5_10: 5.10.162-rt78 -> 5.10.165-rt81
Date: Thu, 02 Feb 2023 21:43:26 +0000
Message-ID: <214020.c1414414491@nixpkgs.nixlore.dev>
In-Reply-To: <214020@nixpkgs.nixlore.dev>
References: <214020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214020#issuecomment-1414414491
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-214020-to-release-22.11 origin/release-22.11
cd .worktree/backport-214020-to-release-22.11
git checkout -b backport-214020-to-release-22.11
ancref=$(git merge-base 0ca4180e7c8f2bd102501641d43888eb9bdfa1ec c5a87e620c5f0c8206a3fd5951a705502ee1a724)
git cherry-pick -x $ancref..c5a87e620c5f0c8206a3fd5951a705502ee1a724
```
