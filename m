From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-bin: 2.11.0 -> 2.12.0
Date: Sat, 08 Apr 2023 09:16:47 +0000
Message-ID: <225174.c1500833884@nixpkgs.nixlore.dev>
In-Reply-To: <225174@nixpkgs.nixlore.dev>
References: <225174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225174#issuecomment-1500833884
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-225174-to-release-22.11 origin/release-22.11
cd .worktree/backport-225174-to-release-22.11
git checkout -b backport-225174-to-release-22.11
ancref=$(git merge-base cd07e0258cf73e1bcbd0c9abc5513baa091ee801 09d8f40cc3ea3c007e25256d9c75271410c5a55d)
git cherry-pick -x $ancref..09d8f40cc3ea3c007e25256d9c75271410c5a55d
```
