From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.42 -> 2.0.43
Date: Fri, 17 Mar 2023 15:31:58 +0000
Message-ID: <221596.c1474019358@nixpkgs.nixlore.dev>
In-Reply-To: <221596@nixpkgs.nixlore.dev>
References: <221596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221596#issuecomment-1474019358
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-221596-to-release-22.11 origin/release-22.11
cd .worktree/backport-221596-to-release-22.11
git checkout -b backport-221596-to-release-22.11
ancref=$(git merge-base cefb9fda9fec9b56c4d51f8c368dfea96c851eba 553ef59470dc3f1193be49181cbcca2bfb823eb3)
git cherry-pick -x $ancref..553ef59470dc3f1193be49181cbcca2bfb823eb3
```
