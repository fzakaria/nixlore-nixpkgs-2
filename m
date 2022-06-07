From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: 1.24.0 -> 1.24.1
Date: Tue, 07 Jun 2022 08:27:01 +0000
Message-ID: <176634.c1148359175@nixpkgs.nixlore.dev>
In-Reply-To: <176634@nixpkgs.nixlore.dev>
References: <176634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176634#issuecomment-1148359175
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-176634-to-release-22.05 origin/release-22.05
cd .worktree/backport-176634-to-release-22.05
git checkout -b backport-176634-to-release-22.05
ancref=$(git merge-base 6dd66a05930d0ffc11796466cb6dea24945f625e 7708f1e48c77d663659b4b961f5976376820293f)
git cherry-pick -x $ancref..7708f1e48c77d663659b4b961f5976376820293f
```
