From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.38.1 -> 2.38.2
Date: Sat, 05 Nov 2022 14:29:48 +0000
Message-ID: <199693.c1304557325@nixpkgs.nixlore.dev>
In-Reply-To: <199693@nixpkgs.nixlore.dev>
References: <199693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199693#issuecomment-1304557325
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-199693-to-release-22.05 origin/release-22.05
cd .worktree/backport-199693-to-release-22.05
git checkout -b backport-199693-to-release-22.05
ancref=$(git merge-base afd83510bee2a413e623d95552d3487327e361c7 12c069cd35b7aeec713207be0c1190cb8a68190c)
git cherry-pick -x $ancref..12c069cd35b7aeec713207be0c1190cb8a68190c
```
