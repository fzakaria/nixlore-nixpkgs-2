From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Linux kernel updates 2023-06-28
Date: Thu, 29 Jun 2023 08:01:02 +0000
Message-ID: <240397.c1612591167@nixpkgs.nixlore.dev>
In-Reply-To: <240397@nixpkgs.nixlore.dev>
References: <240397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240397#issuecomment-1612591167
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-240397-to-release-22.11 origin/release-22.11
cd .worktree/backport-240397-to-release-22.11
git checkout -b backport-240397-to-release-22.11
ancref=$(git merge-base 82a4b569eaddf176561ed108b10e9161583ab4c8 0b4e493e58bf92b9784f5c0d562489364d0733e7)
git cherry-pick -x $ancref..0b4e493e58bf92b9784f5c0d562489364d0733e7
```
