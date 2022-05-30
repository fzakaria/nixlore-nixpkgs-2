From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Mon, 30 May 2022 12:15:58 +0000
Message-ID: <173671.c1141085701@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1141085701
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-173671-to-release-22.05 origin/release-22.05
cd .worktree/backport-173671-to-release-22.05
git checkout -b backport-173671-to-release-22.05
ancref=$(git merge-base 90ce1f86b9bec2f468fd82316d12b1f9d24397d7 26243136fe7559eb139d0bc6bda5d8a1ad737a3a)
git cherry-pick -x $ancref..26243136fe7559eb139d0bc6bda5d8a1ad737a3a
```
