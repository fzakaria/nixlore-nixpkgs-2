From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Thu, 15 Sep 2022 14:36:01 +0000
Message-ID: <189975.c1248193172@nixpkgs.nixlore.dev>
In-Reply-To: <189975@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#issuecomment-1248193172
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189975-to-release-22.05 origin/release-22.05
cd .worktree/backport-189975-to-release-22.05
git checkout -b backport-189975-to-release-22.05
ancref=$(git merge-base ac3e43ca8a4f65372657bd9b5c5a28b66921f189 fb3f7d70b438a729f4f10d2e31f546d24bfeb6b2)
git cherry-pick -x $ancref..fb3f7d70b438a729f4f10d2e31f546d24bfeb6b2
```
