From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.93.0 -> 1.94.0
Date: Sat, 14 Oct 2023 22:42:45 +0000
Message-ID: <260332.c1763199668@nixpkgs.nixlore.dev>
In-Reply-To: <260332@nixpkgs.nixlore.dev>
References: <260332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260332#issuecomment-1763199668
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260332-to-release-23.05 origin/release-23.05
cd .worktree/backport-260332-to-release-23.05
git checkout -b backport-260332-to-release-23.05
ancref=$(git merge-base aae49a5cc79bef00b503792e4e467e01970774aa 2a28e230babb2c3ff64059bc683a17829bb2656c)
git cherry-pick -x $ancref..2a28e230babb2c3ff64059bc683a17829bb2656c
```
