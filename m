From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokuwiki: 2023-04-04 -> 2023-04-04a
Date: Tue, 16 May 2023 07:23:25 +0000
Message-ID: <232160.c1549137456@nixpkgs.nixlore.dev>
In-Reply-To: <232160@nixpkgs.nixlore.dev>
References: <232160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232160#issuecomment-1549137456
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-232160-to-release-22.11 origin/release-22.11
cd .worktree/backport-232160-to-release-22.11
git checkout -b backport-232160-to-release-22.11
ancref=$(git merge-base 9318364586592bb95c8b1091427a501348960971 4341067c94e593d68c52a243c4d55532f837ebc0)
git cherry-pick -x $ancref..4341067c94e593d68c52a243c4d55532f837ebc0
```
