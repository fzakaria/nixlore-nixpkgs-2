From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quictls: 3.0.9-quic1 -> 3.0.10-quic1
Date: Mon, 07 Aug 2023 03:22:42 +0000
Message-ID: <247537.c1667127569@nixpkgs.nixlore.dev>
In-Reply-To: <247537@nixpkgs.nixlore.dev>
References: <247537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247537#issuecomment-1667127569
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-247537-to-release-23.05 origin/release-23.05
cd .worktree/backport-247537-to-release-23.05
git checkout -b backport-247537-to-release-23.05
ancref=$(git merge-base 43d00bbe181eef0f4e7117e9c7a34213f9ed0bbb 472ad2b1eff10ca44a5cdb9842f40819e0fa1dea)
git cherry-pick -x $ancref..472ad2b1eff10ca44a5cdb9842f40819e0fa1dea
```
