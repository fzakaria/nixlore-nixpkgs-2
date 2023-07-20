From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.5+k3s1 -> 1.26.6+k3s1
Date: Thu, 20 Jul 2023 11:59:24 +0000
Message-ID: <242272.c1643794469@nixpkgs.nixlore.dev>
In-Reply-To: <242272@nixpkgs.nixlore.dev>
References: <242272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242272#issuecomment-1643794469
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-242272-to-release-23.05 origin/release-23.05
cd .worktree/backport-242272-to-release-23.05
git checkout -b backport-242272-to-release-23.05
ancref=$(git merge-base 141f167f1430b4c712b73321c4f182261e88329c f4079a45d31bac551b5853ad6f229e27f99a3ad6)
git cherry-pick -x $ancref..f4079a45d31bac551b5853ad6f229e27f99a3ad6
```
