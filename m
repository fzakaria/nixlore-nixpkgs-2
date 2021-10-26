From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-9 -> 7.1.0-11
Date: Tue, 26 Oct 2021 11:22:22 +0000
Message-ID: <142853.c951837736@nixpkgs.nixlore.dev>
In-Reply-To: <142853@nixpkgs.nixlore.dev>
References: <142853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142853#issuecomment-951837736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142853-to-release-21.05 origin/release-21.05
cd .worktree/backport-142853-to-release-21.05
git checkout -b backport-142853-to-release-21.05
ancref=$(git merge-base e4ec7d60597efdeb52a9f04f9cde7b72386ba1a5 e7808cafea59d1ff5b3f62c0bfc498165a7aa1bc)
git cherry-pick -x $ancref..e7808cafea59d1ff5b3f62c0bfc498165a7aa1bc
```
