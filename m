From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellhub-agent: 0.12.3 -> 0.12.4
Date: Thu, 03 Aug 2023 16:55:50 +0000
Message-ID: <246968.c1664323247@nixpkgs.nixlore.dev>
In-Reply-To: <246968@nixpkgs.nixlore.dev>
References: <246968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246968#issuecomment-1664323247
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-246968-to-release-23.05 origin/release-23.05
cd .worktree/backport-246968-to-release-23.05
git checkout -b backport-246968-to-release-23.05
ancref=$(git merge-base 939ba40498564c0bd6fc54fe43b9181a0c3627b7 600ea898ecd6c28751dd3f2d65f174123af51398)
git cherry-pick -x $ancref..600ea898ecd6c28751dd3f2d65f174123af51398
```
