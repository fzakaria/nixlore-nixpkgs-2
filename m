From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable = nixStable
Date: Sun, 12 Jun 2022 08:42:46 +0000
Message-ID: <175603.c1153104208@nixpkgs.nixlore.dev>
In-Reply-To: <175603@nixpkgs.nixlore.dev>
References: <175603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175603#issuecomment-1153104208
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175603-to-release-22.05 origin/release-22.05
cd .worktree/backport-175603-to-release-22.05
git checkout -b backport-175603-to-release-22.05
ancref=$(git merge-base f51cb36f2c98a991b8e4fbe257dc146577075f84 f888642ec69962a5da2e80c69b731d89e61f637d)
git cherry-pick -x $ancref..f888642ec69962a5da2e80c69b731d89e61f637d
```
