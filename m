From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: move clhep to propagatedBuildInputs
Date: Thu, 18 Aug 2022 15:31:09 +0000
Message-ID: <187017.c1219637013@nixpkgs.nixlore.dev>
In-Reply-To: <187017@nixpkgs.nixlore.dev>
References: <187017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187017#issuecomment-1219637013
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-187017-to-release-22.05 origin/release-22.05
cd .worktree/backport-187017-to-release-22.05
git checkout -b backport-187017-to-release-22.05
ancref=$(git merge-base 8471526587ef16b4841a5c8c9cb49615051f8b02 d23a9eea6f9e74c59b4024c15b262f4fb650586a)
git cherry-pick -x $ancref..d23a9eea6f9e74c59b4024c15b262f4fb650586a
```
