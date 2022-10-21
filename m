From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update nginx packages
Date: Fri, 21 Oct 2022 08:20:06 +0000
Message-ID: <196964.c1286626928@nixpkgs.nixlore.dev>
In-Reply-To: <196964@nixpkgs.nixlore.dev>
References: <196964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196964#issuecomment-1286626928
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196964-to-release-22.05 origin/release-22.05
cd .worktree/backport-196964-to-release-22.05
git checkout -b backport-196964-to-release-22.05
ancref=$(git merge-base c9719e7fd69951b9477d012a6d13a20252de0269 9d676cb01d8254197d85f4771f924065d14149e5)
git cherry-pick -x $ancref..9d676cb01d8254197d85f4771f924065d14149e5
```
