From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grex: 1.4.2 -> 1.4.4
Date: Fri, 25 Aug 2023 08:50:23 +0000
Message-ID: <251182.c1693009757@nixpkgs.nixlore.dev>
In-Reply-To: <251182@nixpkgs.nixlore.dev>
References: <251182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251182#issuecomment-1693009757
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-251182-to-release-23.05 origin/release-23.05
cd .worktree/backport-251182-to-release-23.05
git checkout -b backport-251182-to-release-23.05
ancref=$(git merge-base 4d508127e2b304f889a3c0cdf3471303508b45b5 2ab60c5d294876a32563c3cb303e82bf986d5553)
git cherry-pick -x $ancref..2ab60c5d294876a32563c3cb303e82bf986d5553
```
