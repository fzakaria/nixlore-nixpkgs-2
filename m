From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.50.2 -> 1.51.0
Date: Tue, 25 Jan 2022 21:59:47 +0000
Message-ID: <156756.c1021649008@nixpkgs.nixlore.dev>
In-Reply-To: <156756@nixpkgs.nixlore.dev>
References: <156756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156756#issuecomment-1021649008
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-156756-to-release-21.11 origin/release-21.11
cd .worktree/backport-156756-to-release-21.11
git checkout -b backport-156756-to-release-21.11
ancref=$(git merge-base cd85b9fc42cf385eebf113f05a403622a021fab9 9bdb1f9287581a5b7fe48f4d22c26f4a14678acc)
git cherry-pick -x $ancref..9bdb1f9287581a5b7fe48f4d22c26f4a14678acc
```
