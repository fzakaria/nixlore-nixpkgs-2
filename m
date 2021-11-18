From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-unwrapped: 91.3.0 -> 91.3.1
Date: Thu, 18 Nov 2021 07:34:21 +0000
Message-ID: <146143.c972608588@nixpkgs.nixlore.dev>
In-Reply-To: <146143@nixpkgs.nixlore.dev>
References: <146143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146143#issuecomment-972608588
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-146143-to-release-21.05 origin/release-21.05
cd .worktree/backport-146143-to-release-21.05
git checkout -b backport-146143-to-release-21.05
ancref=$(git merge-base aa7981ebc4e409069baf5aec018419d7a6dfa0e4 1b7f9b01fbefa5d3c31469357d33bd1d9be787ab)
git cherry-pick -x $ancref..1b7f9b01fbefa5d3c31469357d33bd1d9be787ab
```
