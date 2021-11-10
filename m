From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: 2.4.6 -> 2.5.12
Date: Wed, 10 Nov 2021 18:14:21 +0000
Message-ID: <145225.c965611254@nixpkgs.nixlore.dev>
In-Reply-To: <145225@nixpkgs.nixlore.dev>
References: <145225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145225#issuecomment-965611254
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-145225-to-release-21.05 origin/release-21.05
cd .worktree/backport-145225-to-release-21.05
git checkout -b backport-145225-to-release-21.05
ancref=$(git merge-base 2103d78e0b3d1e69bbeb3c6c2ce121bb958fdf40 fcf045e691912ef908a0ee91fb0209daa6ca4377)
git cherry-pick -x $ancref..fcf045e691912ef908a0ee91fb0209daa6ca4377
```
