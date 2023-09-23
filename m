From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-station-14-launcher: 0.21.1 -> 0.22.1
Date: Sat, 23 Sep 2023 04:31:52 +0000
Message-ID: <240410.c1732208089@nixpkgs.nixlore.dev>
In-Reply-To: <240410@nixpkgs.nixlore.dev>
References: <240410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240410#issuecomment-1732208089
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-240410-to-release-23.05 origin/release-23.05
cd .worktree/backport-240410-to-release-23.05
git checkout -b backport-240410-to-release-23.05
ancref=$(git merge-base 1dd7b79d378a7e43136d61d59e01168d9953caef 2efca809cd1c9d3d9d71a7351badefcfc9dd7e00)
git cherry-pick -x $ancref..2efca809cd1c9d3d9d71a7351badefcfc9dd7e00
```
