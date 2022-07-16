From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: fix post start for module
Date: Sat, 16 Jul 2022 00:47:09 +0000
Message-ID: <181579.c1186041282@nixpkgs.nixlore.dev>
In-Reply-To: <181579@nixpkgs.nixlore.dev>
References: <181579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181579#issuecomment-1186041282
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-181579-to-release-22.05 origin/release-22.05
cd .worktree/backport-181579-to-release-22.05
git checkout -b backport-181579-to-release-22.05
ancref=$(git merge-base 26839ce8e094340fb89a718b07a4807eebd984f4 7f55ee3a532e62c2222c9aeab41efaf6ac54869d)
git cherry-pick -x $ancref..7f55ee3a532e62c2222c9aeab41efaf6ac54869d
```
