From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: 3.0.15 -> 3.0.16
Date: Fri, 04 Nov 2022 01:39:55 +0000
Message-ID: <198768.c1302855287@nixpkgs.nixlore.dev>
In-Reply-To: <198768@nixpkgs.nixlore.dev>
References: <198768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198768#issuecomment-1302855287
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-198768-to-release-22.05 origin/release-22.05
cd .worktree/backport-198768-to-release-22.05
git checkout -b backport-198768-to-release-22.05
ancref=$(git merge-base 01bf302d4ab8a5d515892fc5de45409d5a143297 3d98436fd38976a9c2123bf1007c021f4338ecfd)
git cherry-pick -x $ancref..3d98436fd38976a9c2123bf1007c021f4338ecfd
```
