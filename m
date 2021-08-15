From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kernels 2021-08-15
Date: Sun, 15 Aug 2021 22:33:21 +0000
Message-ID: <134205.c899119331@nixpkgs.nixlore.dev>
In-Reply-To: <134205@nixpkgs.nixlore.dev>
References: <134205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134205#issuecomment-899119331
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134205-to-release-21.05 origin/release-21.05
cd .worktree/backport-134205-to-release-21.05
git checkout -b backport-134205-to-release-21.05
ancref=$(git merge-base d5ae62096ef5e602f6517537c53f4e4d1d3310d5 f2e78916b9b72d6e4bb00197f9e79abe1c7b2952)
git cherry-pick -x $ancref..f2e78916b9b72d6e4bb00197f9e79abe1c7b2952
```
