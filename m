From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: 2.3 -> 2.4
Date: Tue, 25 Jul 2023 12:07:49 +0000
Message-ID: <194448.c1649713558@nixpkgs.nixlore.dev>
In-Reply-To: <194448@nixpkgs.nixlore.dev>
References: <194448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194448#issuecomment-1649713558
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-194448-to-release-23.05 origin/release-23.05
cd .worktree/backport-194448-to-release-23.05
git checkout -b backport-194448-to-release-23.05
ancref=$(git merge-base be81e234a5c6e157aaadfbddd02283e596376de9 6ec9e2520787f319a6efd29cb67ed3e51237af7e)
git cherry-pick -x $ancref..6ec9e2520787f319a6efd29cb67ed3e51237af7e
```
