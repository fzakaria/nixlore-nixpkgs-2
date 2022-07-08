From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-boxes: 42.2 -> 42.3
Date: Fri, 08 Jul 2022 18:29:00 +0000
Message-ID: <180624.c1179259343@nixpkgs.nixlore.dev>
In-Reply-To: <180624@nixpkgs.nixlore.dev>
References: <180624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180624#issuecomment-1179259343
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-180624-to-release-22.05 origin/release-22.05
cd .worktree/backport-180624-to-release-22.05
git checkout -b backport-180624-to-release-22.05
ancref=$(git merge-base 11b6b35b900249177f1aa0501c46efbbd2568afc 5f217b2dc27788814c20d2bb3d5302d1261a811f)
git cherry-pick -x $ancref..5f217b2dc27788814c20d2bb3d5302d1261a811f
```
