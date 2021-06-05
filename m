From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viber: use webarchive for a stable source
Date: Sat, 05 Jun 2021 23:16:03 +0000
Message-ID: <125312.c855308785@nixpkgs.nixlore.dev>
In-Reply-To: <125312@nixpkgs.nixlore.dev>
References: <125312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125312#issuecomment-855308785
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125312-to-release-20.09 origin/release-20.09
cd .worktree/backport-125312-to-release-20.09
git checkout -b backport-125312-to-release-20.09
ancref=$(git merge-base 126db3381e1bd3a793591181209f7a9d242ff782 24ba97a40beb3bc913ab724c8e66b97a06d52db1)
git cherry-pick -x $ancref..24ba97a40beb3bc913ab724c8e66b97a06d52db1
```
