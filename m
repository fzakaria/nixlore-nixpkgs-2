From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox{,-bin}-unwrapped: 105.0 -> 105.0.1; also firefox-{beta,devedition}-bin-unwrapped updates
Date: Fri, 23 Sep 2022 13:51:54 +0000
Message-ID: <192522.c1256245121@nixpkgs.nixlore.dev>
In-Reply-To: <192522@nixpkgs.nixlore.dev>
References: <192522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192522#issuecomment-1256245121
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-192522-to-release-22.05 origin/release-22.05
cd .worktree/backport-192522-to-release-22.05
git checkout -b backport-192522-to-release-22.05
ancref=$(git merge-base 403bfc5a5cc9c8843651bc309b14633fb1e7e1d3 57db102e99bc4f9ba0f835e7ba429e9447f5f3d0)
git cherry-pick -x $ancref..57db102e99bc4f9ba0f835e7ba429e9447f5f3d0
```
