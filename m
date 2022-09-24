From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: 14.20.0 -> 14.20.1, 16.17.0 -> 16.17.1 ,18.9.0 -> 18.9.1
Date: Sat, 24 Sep 2022 04:37:05 +0000
Message-ID: <192688.c1256855366@nixpkgs.nixlore.dev>
In-Reply-To: <192688@nixpkgs.nixlore.dev>
References: <192688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192688#issuecomment-1256855366
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192688-to-release-22.05 origin/release-22.05
cd .worktree/backport-192688-to-release-22.05
git checkout -b backport-192688-to-release-22.05
ancref=$(git merge-base 048f2aa7bf4cfa322f861e07b381efacddbdac71 4c7bfc60006525cf651138d322083a6272b4dd45)
git cherry-pick -x $ancref..4c7bfc60006525cf651138d322083a6272b4dd45
```
