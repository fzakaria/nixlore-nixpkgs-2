From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.4.23 -> 7.4.24, 8.0.10 -> 8.0.11
Date: Fri, 01 Oct 2021 16:43:19 +0000
Message-ID: <140142.c932385210@nixpkgs.nixlore.dev>
In-Reply-To: <140142@nixpkgs.nixlore.dev>
References: <140142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140142#issuecomment-932385210
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-140142-to-release-21.05 origin/release-21.05
cd .worktree/backport-140142-to-release-21.05
git checkout -b backport-140142-to-release-21.05
ancref=$(git merge-base 82155ff501c7622cb2336646bb62f7624261f6d7 6b9eefb85f59c6d0d91b26180c9e1a2b42cb9f7f)
git cherry-pick -x $ancref..6b9eefb85f59c6d0d91b26180c9e1a2b42cb9f7f
```
