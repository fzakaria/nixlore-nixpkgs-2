From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: 5.8 -> 5.8.1
Date: Mon, 14 Mar 2022 13:01:42 +0000
Message-ID: <163139.c1066757051@nixpkgs.nixlore.dev>
In-Reply-To: <163139@nixpkgs.nixlore.dev>
References: <163139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163139#issuecomment-1066757051
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163139-to-release-21.11 origin/release-21.11
cd .worktree/backport-163139-to-release-21.11
git checkout -b backport-163139-to-release-21.11
ancref=$(git merge-base e284b8d4d5e5058f324d10eff9711ee6629e11fb f7b247b1d1e67c4b429d47a19bfaa3d0dba2b6a6)
git cherry-pick -x $ancref..f7b247b1d1e67c4b429d47a19bfaa3d0dba2b6a6
```
