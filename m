From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.6.7 -> 0.4.6.8
Date: Thu, 28 Oct 2021 15:57:44 +0000
Message-ID: <143367.c953982430@nixpkgs.nixlore.dev>
In-Reply-To: <143367@nixpkgs.nixlore.dev>
References: <143367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143367#issuecomment-953982430
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-143367-to-release-21.05 origin/release-21.05
cd .worktree/backport-143367-to-release-21.05
git checkout -b backport-143367-to-release-21.05
ancref=$(git merge-base 837ebb5ac9fce1c8315dcf540877b243f84080ba 73386604849ecc83c0bfcd7409fe1cb8699eb767)
git cherry-pick -x $ancref..73386604849ecc83c0bfcd7409fe1cb8699eb767
```
