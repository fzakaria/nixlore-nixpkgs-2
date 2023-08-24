From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elpa-packages: build xeft dynamic module
Date: Thu, 24 Aug 2023 03:27:33 +0000
Message-ID: <249753.c1690937489@nixpkgs.nixlore.dev>
In-Reply-To: <249753@nixpkgs.nixlore.dev>
References: <249753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249753#issuecomment-1690937489
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-249753-to-release-23.05 origin/release-23.05
cd .worktree/backport-249753-to-release-23.05
git checkout -b backport-249753-to-release-23.05
ancref=$(git merge-base ff194085eb9d58a75906e3d5be5e66d9c2570509 f2a6d6891ed3df33a47e117c830d2ba65a535171)
git cherry-pick -x $ancref..f2a6d6891ed3df33a47e117c830d2ba65a535171
```
