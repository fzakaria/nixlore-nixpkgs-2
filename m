From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis-ltr: 3.22.15 -> 3.22.16
Date: Tue, 07 Feb 2023 15:48:23 +0000
Message-ID: <215108.c1420995718@nixpkgs.nixlore.dev>
In-Reply-To: <215108@nixpkgs.nixlore.dev>
References: <215108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215108#issuecomment-1420995718
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-215108-to-release-22.11 origin/release-22.11
cd .worktree/backport-215108-to-release-22.11
git checkout -b backport-215108-to-release-22.11
ancref=$(git merge-base 4d4c6bd87a5627fe980665a981cfd52bfb36117a 4f77f9a0f4e4c9c5c9d19cf9621b618ab4f39884)
git cherry-pick -x $ancref..4f77f9a0f4e4c9c5c9d19cf9621b618ab4f39884
```
