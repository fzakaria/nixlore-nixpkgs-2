From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin-unwrapped: patch new glxtest/vaapitest binaries
Date: Thu, 08 Jun 2023 11:30:12 +0000
Message-ID: <236625.c1582414901@nixpkgs.nixlore.dev>
In-Reply-To: <236625@nixpkgs.nixlore.dev>
References: <236625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236625#issuecomment-1582414901
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-236625-to-release-23.05 origin/release-23.05
cd .worktree/backport-236625-to-release-23.05
git checkout -b backport-236625-to-release-23.05
ancref=$(git merge-base 290addde28679fbc112e574a9352fe4a9ad5107b e0a901b1e02926788cc92931cc0aedea4036ecad)
git cherry-pick -x $ancref..e0a901b1e02926788cc92931cc0aedea4036ecad
```
