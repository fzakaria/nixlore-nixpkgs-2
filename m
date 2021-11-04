From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-gfx: 4.6.6 -> 4.7.0
Date: Thu, 04 Nov 2021 16:58:25 +0000
Message-ID: <142259.c961235634@nixpkgs.nixlore.dev>
In-Reply-To: <142259@nixpkgs.nixlore.dev>
References: <142259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142259#issuecomment-961235634
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.05
git worktree add -d .worktree/backport-142259-to-release-21.05 origin/release-21.05
cd .worktree/backport-142259-to-release-21.05
git checkout -b backport-142259-to-release-21.05
ancref=$(git merge-base 8018eea2df53ef05fe81fb8383d1d2e8464cc062 329bcd13d6c045c4aea027ee7176046d8ab2e973)
git cherry-pick -x $ancref..329bcd13d6c045c4aea027ee7176046d8ab2e973
```
