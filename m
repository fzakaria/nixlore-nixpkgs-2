From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.4.3 -> 5.4.4
Date: Wed, 12 Oct 2022 19:49:50 +0000
Message-ID: <195329.c1276660906@nixpkgs.nixlore.dev>
In-Reply-To: <195329@nixpkgs.nixlore.dev>
References: <195329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195329#issuecomment-1276660906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-195329-to-release-22.05 origin/release-22.05
cd .worktree/backport-195329-to-release-22.05
git checkout -b backport-195329-to-release-22.05
ancref=$(git merge-base e0ed589d7422c1d7a1bdd1e81289e2428c6ec2a3 5af1ad13f6263c9927917df64400c2888f10a78d)
git cherry-pick -x $ancref..5af1ad13f6263c9927917df64400c2888f10a78d
```
