From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad_1_1 & nomad_1_2: security fixes
Date: Sun, 22 May 2022 09:40:00 +0000
Message-ID: <173822.c1133857265@nixpkgs.nixlore.dev>
In-Reply-To: <173822@nixpkgs.nixlore.dev>
References: <173822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173822#issuecomment-1133857265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-173822-to-release-21.11 origin/release-21.11
cd .worktree/backport-173822-to-release-21.11
git checkout -b backport-173822-to-release-21.11
ancref=$(git merge-base 0d65beb84bea9a2331619c3081b92cdb17f1aeba 829459e679ab98139d0be7f89f50d42dad07fbb8)
git cherry-pick -x $ancref..829459e679ab98139d0be7f89f50d42dad07fbb8
```
