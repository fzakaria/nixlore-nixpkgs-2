From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.36.6 -> 2.36.7
Date: Tue, 30 Aug 2022 22:25:46 +0000
Message-ID: <188815.c1232231812@nixpkgs.nixlore.dev>
In-Reply-To: <188815@nixpkgs.nixlore.dev>
References: <188815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188815#issuecomment-1232231812
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-188815-to-release-22.05 origin/release-22.05
cd .worktree/backport-188815-to-release-22.05
git checkout -b backport-188815-to-release-22.05
ancref=$(git merge-base f3b7d6414b06eb493ed7f258a6938be440b7cdaf cb40cdf49a9dfb5ebaa4dbfbc564420803e5a5cb)
git cherry-pick -x $ancref..cb40cdf49a9dfb5ebaa4dbfbc564420803e5a5cb
```
