From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.303.1 -> 2.303.3
Date: Wed, 26 Jan 2022 12:13:09 +0000
Message-ID: <147327.c1022142479@nixpkgs.nixlore.dev>
In-Reply-To: <147327@nixpkgs.nixlore.dev>
References: <147327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147327#issuecomment-1022142479
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-21.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-21.11
git worktree add -d .worktree/backport-147327-to-release-21.11 origin/release-21.11
cd .worktree/backport-147327-to-release-21.11
git checkout -b backport-147327-to-release-21.11
ancref=$(git merge-base 2d461423f7abcd7df24eedb2610fe19e4fcf130b 3c5996d1e6cebd3d15d0639994cce177459747a7)
git cherry-pick -x $ancref..3c5996d1e6cebd3d15d0639994cce177459747a7
```
