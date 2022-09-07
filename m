From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmctl: 7.1.2 -> 7.2.0
Date: Wed, 07 Sep 2022 21:43:52 +0000
Message-ID: <186983.c1239927430@nixpkgs.nixlore.dev>
In-Reply-To: <186983@nixpkgs.nixlore.dev>
References: <186983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186983#issuecomment-1239927430
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-186983-to-release-22.05 origin/release-22.05
cd .worktree/backport-186983-to-release-22.05
git checkout -b backport-186983-to-release-22.05
ancref=$(git merge-base 7d43d44534a566460dcb1125ce824e2d1e2696f8 d79cd22ab163e929d3a7f408cbfd97d777f65a71)
git cherry-pick -x $ancref..d79cd22ab163e929d3a7f408cbfd97d777f65a71
```
