From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add GSettings schemas path
Date: Sat, 20 Aug 2022 12:51:51 +0000
Message-ID: <185019.c1221309491@nixpkgs.nixlore.dev>
In-Reply-To: <185019@nixpkgs.nixlore.dev>
References: <185019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185019#issuecomment-1221309491
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-185019-to-release-22.05 origin/release-22.05
cd .worktree/backport-185019-to-release-22.05
git checkout -b backport-185019-to-release-22.05
ancref=$(git merge-base 0e83e91b5347502b5624040fd64f7cb40fbe1e23 b52596ca68a1c73bd115cb8570aa978df30f5bd1)
git cherry-pick -x $ancref..b52596ca68a1c73bd115cb8570aa978df30f5bd1
```
