From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adl: init at 3.0.1
Date: Wed, 06 Jul 2022 21:23:02 +0000
Message-ID: <179942.c1176762392@nixpkgs.nixlore.dev>
In-Reply-To: <179942@nixpkgs.nixlore.dev>
References: <179942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179942#issuecomment-1176762392
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-179942-to-release-22.05 origin/release-22.05
cd .worktree/backport-179942-to-release-22.05
git checkout -b backport-179942-to-release-22.05
ancref=$(git merge-base 5be78ea4e1a19f056af412d33e668b52156ae42f a885d43d61a501ffc777809a70ca55c1ce4f29d3)
git cherry-pick -x $ancref..a885d43d61a501ffc777809a70ca55c1ce4f29d3
```
