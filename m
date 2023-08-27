From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: 43.5.0.26155 -> 43.8.0.26955
Date: Sun, 27 Aug 2023 08:10:40 +0000
Message-ID: <251723.c1694601857@nixpkgs.nixlore.dev>
In-Reply-To: <251723@nixpkgs.nixlore.dev>
References: <251723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251723#issuecomment-1694601857
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251723-to-release-23.05 origin/release-23.05
cd .worktree/backport-251723-to-release-23.05
git checkout -b backport-251723-to-release-23.05
ancref=$(git merge-base b1f55d2d6be5eae67b17334d6047cb8db4679d1e 89c4fdc1abe35924aeff30ff3fdc0afe0af0c284)
git cherry-pick -x $ancref..89c4fdc1abe35924aeff30ff3fdc0afe0af0c284
```
