From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2021.05.16 -> 2021.06.06
Date: Sun, 06 Jun 2021 08:31:59 +0000
Message-ID: <125861.c855361235@nixpkgs.nixlore.dev>
In-Reply-To: <125861@nixpkgs.nixlore.dev>
References: <125861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125861#issuecomment-855361235
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-20.09`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally:
```bash
git fetch origin release-20.09
git worktree add -d .worktree/backport-125861-to-release-20.09 origin/release-20.09
cd .worktree/backport-125861-to-release-20.09
git checkout -b backport-125861-to-release-20.09
ancref=$(git merge-base 7935dbda8a83f798c131b737f7778fb773a3bac2 df82caf8df911674f65cf63f388b7820d410c334)
git cherry-pick -x $ancref..df82caf8df911674f65cf63f388b7820d410c334
```
