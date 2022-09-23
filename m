From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.10.1 -> 0.10.2
Date: Fri, 23 Sep 2022 19:11:17 +0000
Message-ID: <191846.c1256579931@nixpkgs.nixlore.dev>
In-Reply-To: <191846@nixpkgs.nixlore.dev>
References: <191846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191846#issuecomment-1256579931
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-191846-to-release-22.05 origin/release-22.05
cd .worktree/backport-191846-to-release-22.05
git checkout -b backport-191846-to-release-22.05
ancref=$(git merge-base 9413ebb2e1ddd5e2d9fea57aedc89d15a32c5a58 f175cb1d8a9b8ebddb4b4aa38eec740e8ff31322)
git cherry-pick -x $ancref..f175cb1d8a9b8ebddb4b4aa38eec740e8ff31322
```
