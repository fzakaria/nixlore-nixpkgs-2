From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.hatch-fancy-pypi-readme: init at 22.3.0
Date: Thu, 01 Sep 2022 14:43:49 +0000
Message-ID: <187999.c1234381600@nixpkgs.nixlore.dev>
In-Reply-To: <187999@nixpkgs.nixlore.dev>
References: <187999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187999#issuecomment-1234381600
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187999-to-release-22.05 origin/release-22.05
cd .worktree/backport-187999-to-release-22.05
git checkout -b backport-187999-to-release-22.05
ancref=$(git merge-base e7312d54f184e5c3e0f1ef29028f6dae8fa34a97 b0beaa821ed622df8783f01ce0f15fdc0a779931)
git cherry-pick -x $ancref..b0beaa821ed622df8783f01ce0f15fdc0a779931
```
