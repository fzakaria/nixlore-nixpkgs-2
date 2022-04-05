From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_7: add patch to fix #163374
Date: Tue, 05 Apr 2022 08:38:14 +0000
Message-ID: <167292.c1088427122@nixpkgs.nixlore.dev>
In-Reply-To: <167292@nixpkgs.nixlore.dev>
References: <167292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167292#issuecomment-1088427122
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-167292-to-release-21.11 origin/release-21.11
cd .worktree/backport-167292-to-release-21.11
git checkout -b backport-167292-to-release-21.11
ancref=$(git merge-base ed3074e07b5ef19b7148aa1a73e1a0afa73ed40c c450b79b1ab8fc66147d3dba503935f36bcaeab1)
git cherry-pick -x $ancref..c450b79b1ab8fc66147d3dba503935f36bcaeab1
```
