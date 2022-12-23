From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: make gzipped docker images faster to update by rsync
Date: Fri, 23 Dec 2022 14:55:22 +0000
Message-ID: <207403.c1364019060@nixpkgs.nixlore.dev>
In-Reply-To: <207403@nixpkgs.nixlore.dev>
References: <207403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207403#issuecomment-1364019060
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-207403-to-release-22.11 origin/release-22.11
cd .worktree/backport-207403-to-release-22.11
git checkout -b backport-207403-to-release-22.11
ancref=$(git merge-base b87dd4348418f81ed6ff1ea71d42266edf86ccd4 d2b0f9a9f66bdf175bfedf0ec72f833993f20162)
git cherry-pick -x $ancref..d2b0f9a9f66bdf175bfedf0ec72f833993f20162
```
