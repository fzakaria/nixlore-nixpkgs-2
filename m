From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: patch path of pkill binary
Date: Fri, 10 Sep 2021 12:29:21 +0000
Message-ID: <137264.c916868117@nixpkgs.nixlore.dev>
In-Reply-To: <137264@nixpkgs.nixlore.dev>
References: <137264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137264#issuecomment-916868117
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137264-to-release-21.05 origin/release-21.05
cd .worktree/backport-137264-to-release-21.05
git checkout -b backport-137264-to-release-21.05
ancref=$(git merge-base 653038c38dee95539f74480e955a2c95000be732 36304fc89dffe99fc1e05e2b9865fbf562d43650)
git cherry-pick -x $ancref..36304fc89dffe99fc1e05e2b9865fbf562d43650
```
