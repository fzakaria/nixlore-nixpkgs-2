From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 4.0.4 -> 5.0.2
Date: Tue, 03 Jan 2023 21:52:34 +0000
Message-ID: <203504.c1370261454@nixpkgs.nixlore.dev>
In-Reply-To: <203504@nixpkgs.nixlore.dev>
References: <203504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203504#issuecomment-1370261454
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-203504-to-release-22.11 origin/release-22.11
cd .worktree/backport-203504-to-release-22.11
git checkout -b backport-203504-to-release-22.11
ancref=$(git merge-base d7e2c900d7330e3f748ec1239ba169691521563b 27d6a8b410d9e5280d6e76692156dce5d9d6ef86)
git cherry-pick -x $ancref..27d6a8b410d9e5280d6e76692156dce5d9d6ef86
```
