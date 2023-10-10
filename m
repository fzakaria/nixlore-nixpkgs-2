From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker-miners: 3.5.2 -> 3.5.3
Date: Tue, 10 Oct 2023 05:46:42 +0000
Message-ID: <260052.c1754431271@nixpkgs.nixlore.dev>
In-Reply-To: <260052@nixpkgs.nixlore.dev>
References: <260052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260052#issuecomment-1754431271
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260052-to-release-23.05 origin/release-23.05
cd .worktree/backport-260052-to-release-23.05
git checkout -b backport-260052-to-release-23.05
ancref=$(git merge-base 07215db4cb753f6d71f1bb9cf9750f8eb9793cec a4de796d1dffc24a9ca18c7f7358c19fdf8d1726)
git cherry-pick -x $ancref..a4de796d1dffc24a9ca18c7f7358c19fdf8d1726
```
