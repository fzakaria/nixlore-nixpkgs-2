From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: add wrapPythonPrograms
Date: Wed, 04 Aug 2021 09:43:47 +0000
Message-ID: <132373.c892518500@nixpkgs.nixlore.dev>
In-Reply-To: <132373@nixpkgs.nixlore.dev>
References: <132373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132373#issuecomment-892518500
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-132373-to-release-21.05 origin/release-21.05
cd .worktree/backport-132373-to-release-21.05
git checkout -b backport-132373-to-release-21.05
ancref=$(git merge-base f427121142d2a5f3305fc5dd96cf84e7ba896cd3 507d310cdad329035b5c631bbf806654fe96a0f3)
git cherry-pick -x $ancref..507d310cdad329035b5c631bbf806654fe96a0f3
```
