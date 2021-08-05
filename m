From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: 1.0.8 -> 1.0.9
Date: Thu, 05 Aug 2021 00:06:10 +0000
Message-ID: <131980.c893056368@nixpkgs.nixlore.dev>
In-Reply-To: <131980@nixpkgs.nixlore.dev>
References: <131980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131980#issuecomment-893056368
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-131980-to-release-21.05 origin/release-21.05
cd .worktree/backport-131980-to-release-21.05
git checkout -b backport-131980-to-release-21.05
ancref=$(git merge-base 3936313b1f13c198ee1ae56009db55fd6a87ab02 f6eb8281ad7426120bd7112708015777ecd912d9)
git cherry-pick -x $ancref..f6eb8281ad7426120bd7112708015777ecd912d9
```
