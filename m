From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: 2.241 -> 2.242
Date: Fri, 03 Sep 2021 08:05:01 +0000
Message-ID: <132574.c912343924@nixpkgs.nixlore.dev>
In-Reply-To: <132574@nixpkgs.nixlore.dev>
References: <132574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132574#issuecomment-912343924
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132574-to-release-21.05 origin/release-21.05
cd .worktree/backport-132574-to-release-21.05
git checkout -b backport-132574-to-release-21.05
ancref=$(git merge-base 53fc3687c3be895c7bef160640f42e34886f89b3 bceb34c9a525e7c21f84ae9b8bbc4d7cf2b20ba4)
git cherry-pick -x $ancref..bceb34c9a525e7c21f84ae9b8bbc4d7cf2b20ba4
```
