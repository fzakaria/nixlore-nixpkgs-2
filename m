From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.0-14 -> 7.1.0-15
Date: Tue, 23 Nov 2021 04:04:16 +0000
Message-ID: <146908.c976152220@nixpkgs.nixlore.dev>
In-Reply-To: <146908@nixpkgs.nixlore.dev>
References: <146908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146908#issuecomment-976152220
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin staging-21.05
git worktree add -d .worktree/backport-146908-to-staging-21.05 origin/staging-21.05
cd .worktree/backport-146908-to-staging-21.05
git checkout -b backport-146908-to-staging-21.05
ancref=$(git merge-base 54962ddabc4cb652ab617a250ed4dc0bec54d1e3 d3c7e5801f572697f0483436dff80fc4ffa1658d)
git cherry-pick -x $ancref..d3c7e5801f572697f0483436dff80fc4ffa1658d
```
