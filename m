From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.69.2 -> 0.70.2
Date: Sun, 23 Jul 2023 17:35:37 +0000
Message-ID: <241667.c1646900128@nixpkgs.nixlore.dev>
In-Reply-To: <241667@nixpkgs.nixlore.dev>
References: <241667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241667#issuecomment-1646900128
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-241667-to-release-23.05 origin/release-23.05
cd .worktree/backport-241667-to-release-23.05
git checkout -b backport-241667-to-release-23.05
ancref=$(git merge-base 1ac0d12079c9ab32b3c32982b7002f63f0328d36 b926effb7684c54b85362e38d773393e165bba78)
git cherry-pick -x $ancref..b926effb7684c54b85362e38d773393e165bba78
```
