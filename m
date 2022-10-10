From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Vscode extensions updates
Date: Mon, 10 Oct 2022 14:42:57 +0000
Message-ID: <194718.c1273424021@nixpkgs.nixlore.dev>
In-Reply-To: <194718@nixpkgs.nixlore.dev>
References: <194718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194718#issuecomment-1273424021
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-194718-to-release-22.05 origin/release-22.05
cd .worktree/backport-194718-to-release-22.05
git checkout -b backport-194718-to-release-22.05
ancref=$(git merge-base 7c164f4bea71d74d98780ab7be4f9105630a2eba 04cfb304072420df756c1012fef334d225e3b4df)
git cherry-pick -x $ancref..04cfb304072420df756c1012fef334d225e3b4df
```
