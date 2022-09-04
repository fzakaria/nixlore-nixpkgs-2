From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.0.9 -> 1.0.1.0
Date: Sun, 04 Sep 2022 11:26:28 +0000
Message-ID: <189610.c1236316254@nixpkgs.nixlore.dev>
In-Reply-To: <189610@nixpkgs.nixlore.dev>
References: <189610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189610#issuecomment-1236316254
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189610-to-release-22.05 origin/release-22.05
cd .worktree/backport-189610-to-release-22.05
git checkout -b backport-189610-to-release-22.05
ancref=$(git merge-base 12a9446c6e859e61ac9ebeb196e66c57798c5bf1 92354582ddf5040015a785aba867ed92c65afdea)
git cherry-pick -x $ancref..92354582ddf5040015a785aba867ed92c65afdea
```
