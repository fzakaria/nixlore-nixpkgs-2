From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: increase silent timeout to 14400s (4h)
Date: Sun, 08 Aug 2021 05:43:37 +0000
Message-ID: <129273.c894746862@nixpkgs.nixlore.dev>
In-Reply-To: <129273@nixpkgs.nixlore.dev>
References: <129273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129273#issuecomment-894746862
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-129273-to-release-21.05 origin/release-21.05
cd .worktree/backport-129273-to-release-21.05
git checkout -b backport-129273-to-release-21.05
ancref=$(git merge-base 2ad68cf900173268d49f7b9964f1cf9edb548437 919e2a98ac1090be9be5ed673bc5c402f347bae7)
git cherry-pick -x $ancref..919e2a98ac1090be9be5ed673bc5c402f347bae7
```
