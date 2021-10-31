From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-11 -> 7.1.0-13
Date: Sun, 31 Oct 2021 13:13:22 +0000
Message-ID: <143338.c955698568@nixpkgs.nixlore.dev>
In-Reply-To: <143338@nixpkgs.nixlore.dev>
References: <143338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143338#issuecomment-955698568
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, due to an unknown script error.

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143338-to-release-21.05 origin/release-21.05
cd .worktree/backport-143338-to-release-21.05
git checkout -b backport-143338-to-release-21.05
ancref=$(git merge-base 7469b8b84b1dcfa349ea9c4de72e6872ec4431be b90d3b02a3061d24d80ee9826da6ee4a1e673f1a)
git cherry-pick -x $ancref..b90d3b02a3061d24d80ee9826da6ee4a1e673f1a
```
