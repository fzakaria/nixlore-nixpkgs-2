From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Tue, 15 Nov 2022 22:20:22 +0000
Message-ID: <201367.c1315938990@nixpkgs.nixlore.dev>
In-Reply-To: <201367@nixpkgs.nixlore.dev>
References: <201367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201367#issuecomment-1315938990
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-201367-to-release-22.05 origin/release-22.05
cd .worktree/backport-201367-to-release-22.05
git checkout -b backport-201367-to-release-22.05
ancref=$(git merge-base 026f64fc17be49e481af3e0ec6833a55e582b853 b97cda7d44aa78fe915df7b0c18e3d6ed9edd157)
git cherry-pick -x $ancref..b97cda7d44aa78fe915df7b0c18e3d6ed9edd157
```
