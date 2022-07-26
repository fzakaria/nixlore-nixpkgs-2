From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-kernels: 5.18.13 -> 5.18.14
Date: Tue, 26 Jul 2022 00:43:47 +0000
Message-ID: <182703.c1194830021@nixpkgs.nixlore.dev>
In-Reply-To: <182703@nixpkgs.nixlore.dev>
References: <182703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182703#issuecomment-1194830021
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-182703-to-release-22.05 origin/release-22.05
cd .worktree/backport-182703-to-release-22.05
git checkout -b backport-182703-to-release-22.05
ancref=$(git merge-base 41a2795b767d0155ac2f3590dce66ffc9637390a 6f8b42bb02e543188bfb8a36f8d2bb47a363be0c)
git cherry-pick -x $ancref..6f8b42bb02e543188bfb8a36f8d2bb47a363be0c
```
