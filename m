From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: 2.292.0 -> 2.293.0
Date: Wed, 15 Jun 2022 21:30:43 +0000
Message-ID: <177180.c1156965207@nixpkgs.nixlore.dev>
In-Reply-To: <177180@nixpkgs.nixlore.dev>
References: <177180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177180#issuecomment-1156965207
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-177180-to-release-22.05 origin/release-22.05
cd .worktree/backport-177180-to-release-22.05
git checkout -b backport-177180-to-release-22.05
ancref=$(git merge-base e3243028b5a8d434330dba1f11e8c555663f408b 0df74af7a913d8b869ba07a44786bfcb964e403b)
git cherry-pick -x $ancref..0df74af7a913d8b869ba07a44786bfcb964e403b
```
