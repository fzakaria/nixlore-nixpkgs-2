From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.kimageformats: fix CVE-2021-36083
Date: Tue, 13 Jul 2021 22:38:30 +0000
Message-ID: <130115.c879451853@nixpkgs.nixlore.dev>
In-Reply-To: <130115@nixpkgs.nixlore.dev>
References: <130115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130115#issuecomment-879451853
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-130115-to-release-21.05 origin/release-21.05
cd .worktree/backport-130115-to-release-21.05
git checkout -b backport-130115-to-release-21.05
ancref=$(git merge-base cea6f61f2e31c56e3fc746231ad797436f6bbe9f 816bfbffb1e51fd5da4a4a215ac98b763a8a6595)
git cherry-pick -x $ancref..816bfbffb1e51fd5da4a4a215ac98b763a8a6595
```
