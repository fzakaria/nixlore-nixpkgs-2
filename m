From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legendary-gl: 0.20.27 -> 0.20.28
Date: Sun, 11 Sep 2022 15:43:28 +0000
Message-ID: <189456.c1242990906@nixpkgs.nixlore.dev>
In-Reply-To: <189456@nixpkgs.nixlore.dev>
References: <189456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189456#issuecomment-1242990906
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-189456-to-release-22.05 origin/release-22.05
cd .worktree/backport-189456-to-release-22.05
git checkout -b backport-189456-to-release-22.05
ancref=$(git merge-base b4ec790ac6e66d2863ba030eb4b03e403af120d9 87b7e89ebfeb6d9a6fa1a2f18a900370af3fd32a)
git cherry-pick -x $ancref..87b7e89ebfeb6d9a6fa1a2f18a900370af3fd32a
```
