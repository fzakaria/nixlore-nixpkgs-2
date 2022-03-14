From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bcachefs: unstable-2022-01-12 -> unstable-2022-03-09
Date: Mon, 14 Mar 2022 14:40:11 +0000
Message-ID: <163433.c1066883465@nixpkgs.nixlore.dev>
In-Reply-To: <163433@nixpkgs.nixlore.dev>
References: <163433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163433#issuecomment-1066883465
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-163433-to-release-21.11 origin/release-21.11
cd .worktree/backport-163433-to-release-21.11
git checkout -b backport-163433-to-release-21.11
ancref=$(git merge-base 31961f641557fb4b9c96250e68f520a768d5e303 3b01bd6249cf90bfd7048003e8f2f9e98371c00d)
git cherry-pick -x $ancref..3b01bd6249cf90bfd7048003e8f2f9e98371c00d
```
