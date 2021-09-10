From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libopenmpt: 0.5.10 -> 0.5.11
Date: Fri, 10 Sep 2021 18:57:03 +0000
Message-ID: <137093.c917137267@nixpkgs.nixlore.dev>
In-Reply-To: <137093@nixpkgs.nixlore.dev>
References: <137093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137093#issuecomment-917137267
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-137093-to-release-21.05 origin/release-21.05
cd .worktree/backport-137093-to-release-21.05
git checkout -b backport-137093-to-release-21.05
ancref=$(git merge-base 4ee9590d2ff6061c910056076f6d77fb400cce91 68178096c65de75036508e47b965043bed33d4a1)
git cherry-pick -x $ancref..68178096c65de75036508e47b965043bed33d4a1
```
