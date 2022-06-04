From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.44.1 -> 5.45.0
Date: Sat, 04 Jun 2022 02:07:45 +0000
Message-ID: <176165.c1146497692@nixpkgs.nixlore.dev>
In-Reply-To: <176165@nixpkgs.nixlore.dev>
References: <176165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176165#issuecomment-1146497692
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-176165-to-release-21.11 origin/release-21.11
cd .worktree/backport-176165-to-release-21.11
git checkout -b backport-176165-to-release-21.11
ancref=$(git merge-base 628d7a800c19958a9919d1aea4bc498559ee65bc 1a931f6eca1503bcd5ce8340850a7879f9155abd)
git cherry-pick -x $ancref..1a931f6eca1503bcd5ce8340850a7879f9155abd
```
