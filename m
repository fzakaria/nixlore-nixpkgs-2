From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] changedetection-io: 0.40.3 -> 0.45.3
Date: Sun, 15 Oct 2023 08:34:43 +0000
Message-ID: <260908.c1763321382@nixpkgs.nixlore.dev>
In-Reply-To: <260908@nixpkgs.nixlore.dev>
References: <260908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260908#issuecomment-1763321382
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-260908-to-release-23.05 origin/release-23.05
cd .worktree/backport-260908-to-release-23.05
git checkout -b backport-260908-to-release-23.05
ancref=$(git merge-base 0b4f3f07d7861541294b4b1b4e50bebe32d954df 567547a0e8d19ca17501ed1cc8316995c5655daa)
git cherry-pick -x $ancref..567547a0e8d19ca17501ed1cc8316995c5655daa
```
