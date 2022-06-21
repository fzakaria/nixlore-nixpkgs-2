From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unvanquished: fix sdl event overflow
Date: Tue, 21 Jun 2022 22:34:33 +0000
Message-ID: <178106.c1162429900@nixpkgs.nixlore.dev>
In-Reply-To: <178106@nixpkgs.nixlore.dev>
References: <178106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178106#issuecomment-1162429900
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-178106-to-release-22.05 origin/release-22.05
cd .worktree/backport-178106-to-release-22.05
git checkout -b backport-178106-to-release-22.05
ancref=$(git merge-base 5041c1bd4b505e6b55dd93e28afa2f2172eaa90c 3c733711e349188a8d08290eedb1ef27589325b5)
git cherry-pick -x $ancref..3c733711e349188a8d08290eedb1ef27589325b5
```
