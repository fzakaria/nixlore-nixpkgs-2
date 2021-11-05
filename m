From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CuboCore.packages: added
Date: Fri, 05 Nov 2021 03:05:43 +0000
Message-ID: <142380.c961592416@nixpkgs.nixlore.dev>
In-Reply-To: <142380@nixpkgs.nixlore.dev>
References: <142380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142380#issuecomment-961592416
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142380-to-release-21.05 origin/release-21.05
cd .worktree/backport-142380-to-release-21.05
git checkout -b backport-142380-to-release-21.05
ancref=$(git merge-base 3ef1d2a9602c18f8742e1fb63d5ae9867092e3d6 c33e3917126e8237a9b7a1894ad8b081383db621)
git cherry-pick -x $ancref..c33e3917126e8237a9b7a1894ad8b081383db621
```
