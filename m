From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumBeta: 115.0.5790.98 -> 116.0.5845.50
Date: Tue, 19 Sep 2023 17:17:16 +0000
Message-ID: <245573.c1726146006@nixpkgs.nixlore.dev>
In-Reply-To: <245573@nixpkgs.nixlore.dev>
References: <245573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245573#issuecomment-1726146006
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-245573-to-release-23.05 origin/release-23.05
cd .worktree/backport-245573-to-release-23.05
git checkout -b backport-245573-to-release-23.05
ancref=$(git merge-base 78df3591ec67310b8cc4b753e1496999da2678cf 268003b217bc349487d02c596e47bc3f9a8704a1)
git cherry-pick -x $ancref..268003b217bc349487d02c596e47bc3f9a8704a1
```
