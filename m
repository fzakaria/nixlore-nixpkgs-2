From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass: 1.63.3 -> 1.64.1
Date: Fri, 28 Jul 2023 13:08:53 +0000
Message-ID: <245776.c1655658974@nixpkgs.nixlore.dev>
In-Reply-To: <245776@nixpkgs.nixlore.dev>
References: <245776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245776#issuecomment-1655658974
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245776-to-release-23.05 origin/release-23.05
cd .worktree/backport-245776-to-release-23.05
git checkout -b backport-245776-to-release-23.05
ancref=$(git merge-base 78faafa6e6684acd1ec9770161a85d3b83caf7c5 f2954a87e2f933f8ab64da95b00dc6bc67feb34c)
git cherry-pick -x $ancref..f2954a87e2f933f8ab64da95b00dc6bc67feb34c
```
