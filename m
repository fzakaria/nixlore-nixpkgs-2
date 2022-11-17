From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: 2.9.0.beta11 -> 2.9.0.beta12
Date: Thu, 17 Nov 2022 01:04:02 +0000
Message-ID: <201236.c1317905745@nixpkgs.nixlore.dev>
In-Reply-To: <201236@nixpkgs.nixlore.dev>
References: <201236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201236#issuecomment-1317905745
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201236-to-release-22.05 origin/release-22.05
cd .worktree/backport-201236-to-release-22.05
git checkout -b backport-201236-to-release-22.05
ancref=$(git merge-base 8fd694f5dec40a451ae821e551756fe23c58b8d6 4b5d9e651457910ad87c0abd1433475b11183691)
git cherry-pick -x $ancref..4b5d9e651457910ad87c0abd1433475b11183691
```
