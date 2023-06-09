From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: 5.0.2 -> 5.0.3
Date: Fri, 09 Jun 2023 06:16:33 +0000
Message-ID: <235198.c1584034181@nixpkgs.nixlore.dev>
In-Reply-To: <235198@nixpkgs.nixlore.dev>
References: <235198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235198#issuecomment-1584034181
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-235198-to-release-22.11 origin/release-22.11
cd .worktree/backport-235198-to-release-22.11
git checkout -b backport-235198-to-release-22.11
ancref=$(git merge-base 3a1e7765172c444c348dde552ab4fa549ef59b27 3085e24225814cee433d975233a7db18cebad1e9)
git cherry-pick -x $ancref..3085e24225814cee433d975233a7db18cebad1e9
```
