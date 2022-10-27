From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wire desktop bump
Date: Thu, 27 Oct 2022 11:52:54 +0000
Message-ID: <196593.c1293412842@nixpkgs.nixlore.dev>
In-Reply-To: <196593@nixpkgs.nixlore.dev>
References: <196593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196593#issuecomment-1293412842
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-196593-to-release-22.05 origin/release-22.05
cd .worktree/backport-196593-to-release-22.05
git checkout -b backport-196593-to-release-22.05
ancref=$(git merge-base 3eadda2cf8cfbdc86e9f44fc145ea5cd23653e8f aa3e6347fc46c5498019823f7df189438ff05638)
git cherry-pick -x $ancref..aa3e6347fc46c5498019823f7df189438ff05638
```
