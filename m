From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.1.0 -> 0.1.1
Date: Tue, 22 Feb 2022 16:58:34 +0000
Message-ID: <160401.c1048009544@nixpkgs.nixlore.dev>
In-Reply-To: <160401@nixpkgs.nixlore.dev>
References: <160401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160401#issuecomment-1048009544
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-160401-to-release-21.11 origin/release-21.11
cd .worktree/backport-160401-to-release-21.11
git checkout -b backport-160401-to-release-21.11
ancref=$(git merge-base 11b3b8dc852bf59646d3ad5342e5d13df41cdb81 fb62113284de15dc4134b82c0857637f58406c9b)
git cherry-pick -x $ancref..fb62113284de15dc4134b82c0857637f58406c9b
```
