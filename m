From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpg-cli: unstable-2021-05-27 -> 0.3.0
Date: Sun, 30 May 2021 18:01:40 +0000
Message-ID: <124981.c851038007@nixpkgs.nixlore.dev>
In-Reply-To: <124981@nixpkgs.nixlore.dev>
References: <124981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124981#issuecomment-851038007
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-124981-to-release-21.05 origin/release-21.05
cd .worktree/backport-124981-to-release-21.05
git checkout -b backport-124981-to-release-21.05
ancref=$(git merge-base 1788d3d01509a7c943d093661f11a904ff8db2b9 e546f97664601f3828a92f76fa2b2a12d05fb1d5)
git cherry-pick -x $ancref..e546f97664601f3828a92f76fa2b2a12d05fb1d5
```
