From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iay: add module; iay: add myself as a maintainer
Date: Mon, 08 May 2023 09:23:59 +0000
Message-ID: <207797.c1538047244@nixpkgs.nixlore.dev>
In-Reply-To: <207797@nixpkgs.nixlore.dev>
References: <207797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207797#issuecomment-1538047244
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-207797-to-release-22.11 origin/release-22.11
cd .worktree/backport-207797-to-release-22.11
git checkout -b backport-207797-to-release-22.11
ancref=$(git merge-base d72cf7be4825be52c905c816f8d49e1a25bfddc7 93224c214eb3340e2c7c9cb9f063c2220cd9ab74)
git cherry-pick -x $ancref..93224c214eb3340e2c7c9cb9f063c2220cd9ab74
```
