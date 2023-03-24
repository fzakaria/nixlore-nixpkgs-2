From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.39.1 -> 1.40.1
Date: Fri, 24 Mar 2023 04:57:05 +0000
Message-ID: <222820.c1482251021@nixpkgs.nixlore.dev>
In-Reply-To: <222820@nixpkgs.nixlore.dev>
References: <222820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222820#issuecomment-1482251021
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-222820-to-release-22.11 origin/release-22.11
cd .worktree/backport-222820-to-release-22.11
git checkout -b backport-222820-to-release-22.11
ancref=$(git merge-base 17aa990a542a97ea54a0b3d2fc5890a6ce952602 096cb0ea379786b8f0e1ba06ed4285f4b5503545)
git cherry-pick -x $ancref..096cb0ea379786b8f0e1ba06ed4285f4b5503545
```
