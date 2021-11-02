From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux 5.15
Date: Tue, 02 Nov 2021 12:30:57 +0000
Message-ID: <144079.c957455061@nixpkgs.nixlore.dev>
In-Reply-To: <144079@nixpkgs.nixlore.dev>
References: <144079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144079#issuecomment-957455061
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-144079-to-release-21.05 origin/release-21.05
cd .worktree/backport-144079-to-release-21.05
git checkout -b backport-144079-to-release-21.05
ancref=$(git merge-base faebe1d4edce36096487b8fa050f8e6c8fd4a8db 256a798f826696ba7babda4cd150cb952519ff29)
git cherry-pick -x $ancref..256a798f826696ba7babda4cd150cb952519ff29
```
