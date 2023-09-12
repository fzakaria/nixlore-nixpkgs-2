From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Tue, 12 Sep 2023 07:46:07 +0000
Message-ID: <254551.c1715176876@nixpkgs.nixlore.dev>
In-Reply-To: <254551@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#issuecomment-1715176876
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-254551-to-release-23.05 origin/release-23.05
cd .worktree/backport-254551-to-release-23.05
git checkout -b backport-254551-to-release-23.05
ancref=$(git merge-base ade414b6c7b9b5fe5cf69d4a1508973f7f4787f0 62b2ff176f68595c03c1ce27b0d68fd1c0bb7483)
git cherry-pick -x $ancref..62b2ff176f68595c03c1ce27b0d68fd1c0bb7483
```
