From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox 118.0, 115.3.0esr
Date: Wed, 27 Sep 2023 02:28:37 +0000
Message-ID: <257265.c1736573149@nixpkgs.nixlore.dev>
In-Reply-To: <257265@nixpkgs.nixlore.dev>
References: <257265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257265#issuecomment-1736573149
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-257265-to-release-23.05 origin/release-23.05
cd .worktree/backport-257265-to-release-23.05
git checkout -b backport-257265-to-release-23.05
ancref=$(git merge-base 6f3a09928e4e27a7839b174e24a8293f027aba42 63971ee519cafb072d13416ea834374b3f4e9abe)
git cherry-pick -x $ancref..63971ee519cafb072d13416ea834374b3f4e9abe
```
