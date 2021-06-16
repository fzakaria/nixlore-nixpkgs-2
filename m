From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.boost-histogram: init at 1.0.2
Date: Wed, 16 Jun 2021 01:09:36 +0000
Message-ID: <124842.c861933764@nixpkgs.nixlore.dev>
In-Reply-To: <124842@nixpkgs.nixlore.dev>
References: <124842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124842#issuecomment-861933764
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124842-to-release-21.05 origin/release-21.05
cd .worktree/backport-124842-to-release-21.05
git checkout -b backport-124842-to-release-21.05
ancref=$(git merge-base 76dba4bca1e9a4007ae2f8bb7dc6333aa0cb759d 52af3c245a219b055edc9009e4e640f2a5bf5777)
git cherry-pick -x $ancref..52af3c245a219b055edc9009e4e640f2a5bf5777
```
