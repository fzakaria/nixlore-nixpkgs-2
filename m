From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tor-browser-bundle-bin: 12.0.6 -> 12.0.7, update maintainers
Date: Fri, 09 Jun 2023 00:20:33 +0000
Message-ID: <236709.c1583659791@nixpkgs.nixlore.dev>
In-Reply-To: <236709@nixpkgs.nixlore.dev>
References: <236709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236709#issuecomment-1583659791
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236709-to-release-23.05 origin/release-23.05
cd .worktree/backport-236709-to-release-23.05
git checkout -b backport-236709-to-release-23.05
ancref=$(git merge-base 17d63282b27555fada48909a471c8b000e1c8f01 55dbe9fbd23a8fd8fbbbecf549489f2300015497)
git cherry-pick -x $ancref..55dbe9fbd23a8fd8fbbbecf549489f2300015497
```
