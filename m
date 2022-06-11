From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: add overrides for scmrepo and grandalf
Date: Sat, 11 Jun 2022 23:19:14 +0000
Message-ID: <175945.c1153017784@nixpkgs.nixlore.dev>
In-Reply-To: <175945@nixpkgs.nixlore.dev>
References: <175945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175945#issuecomment-1153017784
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-175945-to-release-22.05 origin/release-22.05
cd .worktree/backport-175945-to-release-22.05
git checkout -b backport-175945-to-release-22.05
ancref=$(git merge-base 37b7e36ed12d76d560aad23869ff0b9b5a578ed9 050ca6ef8faeb3f3519478efafad94b847bd8177)
git cherry-pick -x $ancref..050ca6ef8faeb3f3519478efafad94b847bd8177
```
