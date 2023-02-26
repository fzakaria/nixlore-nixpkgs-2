From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enable Multi-Gen LRU in the linux kernel config
Date: Sun, 26 Feb 2023 10:54:11 +0000
Message-ID: <205269.c1445327774@nixpkgs.nixlore.dev>
In-Reply-To: <205269@nixpkgs.nixlore.dev>
References: <205269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205269#issuecomment-1445327774
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-205269-to-release-22.11 origin/release-22.11
cd .worktree/backport-205269-to-release-22.11
git checkout -b backport-205269-to-release-22.11
ancref=$(git merge-base e37ef84b478fa8da0ced96522adfd956fde9047a be2ee8b4a485a56b98cf71583c3cb96acd5fbc0c)
git cherry-pick -x $ancref..be2ee8b4a485a56b98cf71583c3cb96acd5fbc0c
```
