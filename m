From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.diff-so-fancy: 1.4.1 -> 1.4.2
Date: Tue, 15 Jun 2021 20:08:54 +0000
Message-ID: <126887.c861797629@nixpkgs.nixlore.dev>
In-Reply-To: <126887@nixpkgs.nixlore.dev>
References: <126887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126887#issuecomment-861797629
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-126887-to-release-21.05 origin/release-21.05
cd .worktree/backport-126887-to-release-21.05
git checkout -b backport-126887-to-release-21.05
ancref=$(git merge-base 8a362be5fee28b7081fe2c0a37a6b0c53498a4ae d387353590e9a1c6c7206ee6a64551570769b03d)
git cherry-pick -x $ancref..d387353590e9a1c6c7206ee6a64551570769b03d
```
