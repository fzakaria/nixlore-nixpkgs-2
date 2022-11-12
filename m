From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: fix broken info links and version string
Date: Sat, 12 Nov 2022 02:01:08 +0000
Message-ID: <200716.c1312313988@nixpkgs.nixlore.dev>
In-Reply-To: <200716@nixpkgs.nixlore.dev>
References: <200716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200716#issuecomment-1312313988
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-200716-to-release-22.05 origin/release-22.05
cd .worktree/backport-200716-to-release-22.05
git checkout -b backport-200716-to-release-22.05
ancref=$(git merge-base 1ed0a2c21eafcad75f45a19e7306f6eb6bcafdd3 c14697d8031feae1f2b4dd399cdcb4783e0925f3)
git cherry-pick -x $ancref..c14697d8031feae1f2b4dd399cdcb4783e0925f3
```
