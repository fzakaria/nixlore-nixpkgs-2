From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-unwrapped: 113.0.2 -> 114.0
Date: Wed, 07 Jun 2023 13:32:02 +0000
Message-ID: <236108.c1580832700@nixpkgs.nixlore.dev>
In-Reply-To: <236108@nixpkgs.nixlore.dev>
References: <236108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236108#issuecomment-1580832700
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-236108-to-release-22.11 origin/release-22.11
cd .worktree/backport-236108-to-release-22.11
git checkout -b backport-236108-to-release-22.11
ancref=$(git merge-base e8039594435c68eb4f780f3e9bf3972a7399c4b1 d083027ea596861f06ed3cf4f274fd857047c24a)
git cherry-pick -x $ancref..d083027ea596861f06ed3cf4f274fd857047c24a
```
