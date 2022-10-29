From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: reorder TeX toolsets
Date: Sat, 29 Oct 2022 13:47:44 +0000
Message-ID: <198455.c1295841872@nixpkgs.nixlore.dev>
In-Reply-To: <198455@nixpkgs.nixlore.dev>
References: <198455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198455#issuecomment-1295841872
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198455-to-release-22.05 origin/release-22.05
cd .worktree/backport-198455-to-release-22.05
git checkout -b backport-198455-to-release-22.05
ancref=$(git merge-base 7e72f178f71d843fdb72384eb5c3a43d994ce1bf 6758f450df458e3c4b62e501ec4b432a6472d0e7)
git cherry-pick -x $ancref..6758f450df458e3c4b62e501ec4b432a6472d0e7
```
