From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6: 6-0-785-0 -> 6-0-794-0
Date: Wed, 23 Aug 2023 08:16:19 +0000
Message-ID: <250600.c1689498779@nixpkgs.nixlore.dev>
In-Reply-To: <250600@nixpkgs.nixlore.dev>
References: <250600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250600#issuecomment-1689498779
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-250600-to-release-23.05 origin/release-23.05
cd .worktree/backport-250600-to-release-23.05
git checkout -b backport-250600-to-release-23.05
ancref=$(git merge-base 8bccf2aacd2cff75be189b37fa314144e8bd6c54 4920a168dc96f1ea8cc94768f03c8fece6358391)
git cherry-pick -x $ancref..4920a168dc96f1ea8cc94768f03c8fece6358391
```
