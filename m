From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.7_=E2=86=92_2.1.8?=
Date: Mon, 23 Jan 2023 09:31:29 +0000
Message-ID: <211886.c1400037170@nixpkgs.nixlore.dev>
In-Reply-To: <211886@nixpkgs.nixlore.dev>
References: <211886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211886#issuecomment-1400037170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-22.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-22.11
git worktree add -d .worktree/backport-211886-to-release-22.11 origin/release-22.11
cd .worktree/backport-211886-to-release-22.11
git checkout -b backport-211886-to-release-22.11
ancref=$(git merge-base 9c5cffff5959a66471be224f4bb3c1e91a428916 12cb062985575535fd4d6514cbce74b1f086bc29)
git cherry-pick -x $ancref..12cb062985575535fd4d6514cbce74b1f086bc29
```
