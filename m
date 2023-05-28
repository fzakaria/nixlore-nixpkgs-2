From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: update patches
Date: Sun, 28 May 2023 11:10:17 +0000
Message-ID: <234600.c1566090778@nixpkgs.nixlore.dev>
In-Reply-To: <234600@nixpkgs.nixlore.dev>
References: <234600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234600#issuecomment-1566090778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-22.11
git worktree add -d .worktree/backport-234600-to-staging-22.11 origin/staging-22.11
cd .worktree/backport-234600-to-staging-22.11
git checkout -b backport-234600-to-staging-22.11
ancref=$(git merge-base 19efa11381a6f57781e565e96c06f9deaef9d8eb 53c4a1381ff1a2c4d6e725f008da4fd1a291bbf6)
git cherry-pick -x $ancref..53c4a1381ff1a2c4d6e725f008da4fd1a291bbf6
```
