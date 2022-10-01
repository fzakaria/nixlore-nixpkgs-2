From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 5.61.0 -> 5.61.1
Date: Sat, 01 Oct 2022 01:53:40 +0000
Message-ID: <193599.c1264193267@nixpkgs.nixlore.dev>
In-Reply-To: <193599@nixpkgs.nixlore.dev>
References: <193599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193599#issuecomment-1264193267
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.05
git worktree add -d .worktree/backport-193599-to-release-22.05 origin/release-22.05
cd .worktree/backport-193599-to-release-22.05
git checkout -b backport-193599-to-release-22.05
ancref=$(git merge-base aeba11edf5b0d65e3cc22ce74be1e4e23941f173 0b87d79621b0ae72bd8a6edb1d2de66754a40b65)
git cherry-pick -x $ancref..0b87d79621b0ae72bd8a6edb1d2de66754a40b65
```
