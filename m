From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.2.0 -> 6.3.2
Date: Tue, 22 Aug 2023 13:00:38 +0000
Message-ID: <249613.c1688143169@nixpkgs.nixlore.dev>
In-Reply-To: <249613@nixpkgs.nixlore.dev>
References: <249613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249613#issuecomment-1688143169
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249613-to-release-23.05 origin/release-23.05
cd .worktree/backport-249613-to-release-23.05
git checkout -b backport-249613-to-release-23.05
ancref=$(git merge-base 66469836beed072969f0e9f77036260020ee85d3 2d9342b9be782d7ea86a46a3615bf129f0897eee)
git cherry-pick -x $ancref..2d9342b9be782d7ea86a46a3615bf129f0897eee
```
