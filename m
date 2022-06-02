From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.59.1 -> 1.60.0
Date: Thu, 02 Jun 2022 18:42:29 +0000
Message-ID: <175607.c1145194329@nixpkgs.nixlore.dev>
In-Reply-To: <175607@nixpkgs.nixlore.dev>
References: <175607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175607#issuecomment-1145194329
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175607-to-release-22.05 origin/release-22.05
cd .worktree/backport-175607-to-release-22.05
git checkout -b backport-175607-to-release-22.05
ancref=$(git merge-base 346b98c22b6eafa236a47744a87bce1fb2ad5148 d0eda68f5b8bb5e3803c925aff973c4aeb288fa6)
git cherry-pick -x $ancref..d0eda68f5b8bb5e3803c925aff973c4aeb288fa6
```
