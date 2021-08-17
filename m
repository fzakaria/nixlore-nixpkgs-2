From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fioctl: 0.18 -> 0.19.1
Date: Tue, 17 Aug 2021 20:26:51 +0000
Message-ID: <134395.c900607097@nixpkgs.nixlore.dev>
In-Reply-To: <134395@nixpkgs.nixlore.dev>
References: <134395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134395#issuecomment-900607097
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-134395-to-release-21.05 origin/release-21.05
cd .worktree/backport-134395-to-release-21.05
git checkout -b backport-134395-to-release-21.05
ancref=$(git merge-base 70dc433f2eb84cc7ed848a30feaa5aab5890d23c 3b610032ea8a90009126d5dfc81ef299895d18b5)
git cherry-pick -x $ancref..3b610032ea8a90009126d5dfc81ef299895d18b5
```
