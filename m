From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Wed, 09 Mar 2022 01:00:24 +0000
Message-ID: <161140.c1062444488@nixpkgs.nixlore.dev>
In-Reply-To: <161140@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#issuecomment-1062444488
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-161140-to-release-21.11 origin/release-21.11
cd .worktree/backport-161140-to-release-21.11
git checkout -b backport-161140-to-release-21.11
ancref=$(git merge-base c790751a59657d98cbfa9cf003688ccf3851ced8 3e3d28cc36e3188ccfbea7e39e5e756b40850455)
git cherry-pick -x $ancref..3e3d28cc36e3188ccfbea7e39e5e756b40850455
```
