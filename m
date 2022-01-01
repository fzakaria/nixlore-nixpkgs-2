From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Check link type based on expanded parameters
Date: Sat, 01 Jan 2022 18:15:55 +0000
Message-ID: <153068.c1003596282@nixpkgs.nixlore.dev>
In-Reply-To: <153068@nixpkgs.nixlore.dev>
References: <153068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153068#issuecomment-1003596282
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-153068-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-153068-to-staging-21.05
git checkout -b backport-153068-to-staging-21.05
ancref=$(git merge-base 4ef64693425b71d687c0a9381cedf83b71006e39 14996789a1803ebef231f5d7ce6193a76ac0f9b1)
git cherry-pick -x $ancref..14996789a1803ebef231f5d7ce6193a76ac0f9b1
```
