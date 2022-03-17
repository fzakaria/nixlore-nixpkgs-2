From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39: 3.9.10 -> 3.9.11; python310: 3.10.2 -> 3.10.3
Date: Thu, 17 Mar 2022 06:45:11 +0000
Message-ID: <164473.c1070378066@nixpkgs.nixlore.dev>
In-Reply-To: <164473@nixpkgs.nixlore.dev>
References: <164473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164473#issuecomment-1070378066
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.11
git worktree add -d .worktree/backport-164473-to-staging-21.11 origin/staging-21.11
cd .worktree/backport-164473-to-staging-21.11
git checkout -b backport-164473-to-staging-21.11
ancref=$(git merge-base 177bd4ed530b9b008b9c164d484ff7dc282af363 fb6dbb05d3aeb76e4677e5ea8ba41fc98286d71f)
git cherry-pick -x $ancref..fb6dbb05d3aeb76e4677e5ea8ba41fc98286d71f
```
