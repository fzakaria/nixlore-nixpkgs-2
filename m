From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.20.0 -> 1.20.1
Date: Sat, 23 Apr 2022 11:08:02 +0000
Message-ID: <169399.c1107453589@nixpkgs.nixlore.dev>
In-Reply-To: <169399@nixpkgs.nixlore.dev>
References: <169399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169399#issuecomment-1107453589
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-169399-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-169399-to-staging-21.11
git checkout -b backport-169399-to-staging-21.11
ancref=$(git merge-base 6caacbbbb69912fb21021c6fd670963c0d960f18 de41cba76ebfe88e1ee3207ebd98a5db7df0c9ad)
git cherry-pick -x $ancref..de41cba76ebfe88e1ee3207ebd98a5db7df0c9ad
```
