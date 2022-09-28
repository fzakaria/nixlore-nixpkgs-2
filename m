From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipfs-cluster: 1.0.2 -> 1.0.4
Date: Wed, 28 Sep 2022 13:24:51 +0000
Message-ID: <191671.c1260911872@nixpkgs.nixlore.dev>
In-Reply-To: <191671@nixpkgs.nixlore.dev>
References: <191671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191671#issuecomment-1260911872
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191671-to-release-22.05 origin/release-22.05
cd .worktree/backport-191671-to-release-22.05
git checkout -b backport-191671-to-release-22.05
ancref=$(git merge-base 2b8f8ede46327f40a0e2c88eab40d56faed90285 13e9aaff5ff6edbe3164ddcb2ad9cf83d7a584ed)
git cherry-pick -x $ancref..13e9aaff5ff6edbe3164ddcb2ad9cf83d7a584ed
```
