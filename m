From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.HashSharedMem: fix build on aarch64-linux
Date: Tue, 13 Jun 2023 17:47:25 +0000
Message-ID: <235646.c1589767710@nixpkgs.nixlore.dev>
In-Reply-To: <235646@nixpkgs.nixlore.dev>
References: <235646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235646#issuecomment-1589767710
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-235646-to-release-23.05 origin/release-23.05
cd .worktree/backport-235646-to-release-23.05
git checkout -b backport-235646-to-release-23.05
ancref=$(git merge-base a6c97bcc7a3028578905924b3fff9a341d332884 01e460d69ecaad102de4aa47370a249d0add3d7d)
git cherry-pick -x $ancref..01e460d69ecaad102de4aa47370a249d0add3d7d
```
