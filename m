From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: 230603-378d4746a -> 230615-90a18f6e7
Date: Fri, 23 Jun 2023 13:03:17 +0000
Message-ID: <239170.c1604255157@nixpkgs.nixlore.dev>
In-Reply-To: <239170@nixpkgs.nixlore.dev>
References: <239170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239170#issuecomment-1604255157
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-239170-to-release-23.05 origin/release-23.05
cd .worktree/backport-239170-to-release-23.05
git checkout -b backport-239170-to-release-23.05
ancref=$(git merge-base 13c9bc70606f9544ed21501cf1d5384c1731b77c 323c6e34c40b8c3bd856990787ca82e1f75505bc)
git cherry-pick -x $ancref..323c6e34c40b8c3bd856990787ca82e1f75505bc
```
